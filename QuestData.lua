-- Materialist quest list. Made by tools/quests.py, so don't edit it by hand.
-- From the WoW Forever client's own tables (wago.tools), AllTheThings and
-- pfQuest; the last two are under the MIT licence, see LICENSE-DATA.txt.
Materialist = Materialist or {}
Materialist.QuestData = {
	pulled = "2026-12-23", build = "1.60.1.71619", quests = 3645, items = 3992,
	-- quest|title|side|classes|r = repeatable, y = yearly|level|map|who gives it
	questRows = [==[

1|The "Chow" Quest (123)aa||||1
2|Sharptalon's Claw|H|||20|1440
6|Bounty on Garrick Padfoot|A|||2|1429|Deputy Willem
8|A Rogue's Deal (1/2)|H||||1420|Calvin Montague
10|The Scrimshank Redemption||||39|1446|Senior Surveyor Fizzledowser
11|Riverpaw Gnoll Bounty|A|||6|1429|Deputy Rainer
16|Give Gerard a Drink|A||r||1429|Gerard Tiller
17|Uldaman Reagent Run|A|||38|1432|Ghak Healtouch
18|Brotherhood of Thieves|A|||2|1429|Deputy Willem
19|Tharil'zun|A|||18|1433|Marshal Marris
20|Blackrock Menace|A|||18|1433|Marshal Marris
22|Goretusk Liver Pie|A|||9|1436|Salma Saldean
23|Ursangous's Paw|H|||20|1440
24|Shadumbra's Head|H|||20|1440
28|Trial of the Lake|H|DRUID||16|1450
29|Trial of the Lake|A|DRUID||16|1450
30|Trial of the Sea Lion|H|DRUID||16|1450
33|Wolves Across the Border|A||||1429|Eagan Peltskinner
34|An Unwelcome Guest|A|||18|1433|Martie Jainrose
36|Westfall Stew (1/2)|A|||9|1436|Verna Furlbrow
38|Westfall Stew (2/2)|A|||9|1436|Salma Saldean
46|Bounty on Murlocs|A|||7|1429|Guard Thomas
47|Gold Dust Exchange|A|||4|1429|Remy "Two Times"
48|Sweet Amber (1/5)|A|||40|1436|Grimbooze Thunderbrew
49|Sweet Amber (2/5)|A|||40|1436|Grimbooze Thunderbrew
50|Sweet Amber (3/5)|A|||40|1436|Grimbooze Thunderbrew
51|Sweet Amber (4/5)|A|||40|1436|Grimbooze Thunderbrew
53|Sweet Amber (5/5)|A|||40|1436|Grimbooze Thunderbrew
54|Report to Goldshire|A||||1429|Marshal McBride
55|Morbent Fel|A|||20|1431|Sven Yorgen
59|Cloth and Leather Armor|A|||7|1429|Marshal Dughan
60|Kobold Candles|A|||3|1429|William Pestle
61|Shipment to Stormwind|A|||3|1429|William Pestle
63|Call of Water (7/9)|H|SHAMAN||20|1413|Islen Waterseer
64|The Forgotten Heirloom|A|||9|1436|Farmer Furlbrow
68|The Legend of Stalvan (3/13)|A|||22|1436|Old Footlocker
70|The Legend of Stalvan (5/13)|A|||22|1429|Innkeeper Farley
71|Report to Thomas|A|||7|1429|Rolf's corpse
74|The Legend of Stalvan (7/13)|A|||22|1453|Sealed Crate
75|The Legend of Stalvan (8/13)|A|||22|1429|Marshal Haggard
77|A Sticky Situation|H|||42|1425|Gilveradin Sunchaser
78|The Legend of Stalvan (9/13)|A|||22|1429|Marshal Haggard
79|The Legend of Stalvan (10/13)|A|||22|1431|Tavernkeep Smitts
80|The Legend of Stalvan (11/13)|A|||22|1431|Commander Althea Ebonlocke
81|Ripple Delivery|H|||42|1425|Gilveradin Sunchaser
82|Noxious Lair Investigation||||39|1446|Senior Surveyor Fizzledowser
83|Red Linen Goods|A|||4|1429|Sara Timberlain
84|Back to Billy|A|||5|1429|"Auntie" Bernice Stonefield
86|Pie for Billy|A|||5|1429|Billy Maclure
87|Goldtooth|A|||5|1429|Billy Maclure
88|Princess Must Die!|A|||6|1429|Ma Stonefield
89|The Everstill Bridge|A|||15|1433|Foreman Oslow
90|Seasoned Wolf Kabobs|A|||18|1431|Chef Grual
91|Solomon's Law|A|||17|1433|Bailiff Conacher
92|Redridge Goulash|A|||15|1433|Chef Breanna
93|Dusky Crab Cakes|A|||17|1431|Chef Grual
94|A Watchful Eye|A|||20|1429|Theocritus
96|Call of Water (9/9)|H|SHAMAN||20|1421|Minor Manifestation of Water
98|The Legend of Stalvan (13/13)|A|||22|1431|Commander Althea Ebonlocke
99|Arugal's Folly (4/5)|H|||9|1421|Dalar Dawnweaver
101|The Totem of Infliction|A|||18|1431|Madame Eva
102|Patrolling Westfall|A|||8|1436|Captain Danuvin
103|Keeper of the Flame||||10|1436|Captain Grayson
104|The Coastal Menace||||15|1436|Captain Grayson
105|Alas, Andorhal|H|||50|1420|High Executor Derrington
106|Young Lovers|A|||5|1429|Maybell Maclure
107|Note to William|A|||5|1429|Gramma Stonefield
112|Collecting Kelp|A|||5|1429|William Pestle
113|Insect Part Analysis (2/2)||||39|1446|Alchemist Pestlezugg
114|The Escape|A|||5|1429|William Pestle
115|Shadow Magic|A|||18|1433|Marshal Marris
116|Dry Times|A|||12|1433|Barkeep Daniels
117|Thunderbrew|A||r||1436|Grimbooze Thunderbrew
118|The Price of Shoes|A|||14|1433|Verner Osgood
119|Return to Verner|A|||13|1429|Smith Argus
120|Messenger to Stormwind (1/2)|A|||14|1433|Magistrate Solomon
121|Messenger to Stormwind (2/2)|A|||14|1453|General Marcus Jonathan
122|Underbelly Scales|A|||14|1433|Verner Osgood
123|The Collector|A|||7
125|The Lost Tools|A|||15|1433|Foreman Oslow
126|Howling in the Hills|A|||15|1433|Verner Osgood
127|Selling Fish|A|||16|1433|Dockmaster Baren
129|A Free Lunch|A|||12|1433|Darcy
131|Delivering Daffodils|A|||12|1433|Martie Jainrose
132|The Defias Brotherhood (2/7)|A|||14|1433|Wiley the Black
133|Ghoulish Effigy|A|||20|1431|Abercrombie
134|Ogre Thieves|A|||20|1431|Abercrombie
135|The Defias Brotherhood (3/7)|A|||14|1436|Gryan Stoutmantle
136|Captain Sanders' Hidden Treasure (1/4)||||10
138|Captain Sanders' Hidden Treasure (2/4)||||10|1436|Captain's Footlocker
139|Captain Sanders' Hidden Treasure (3/4)||||10|1436|Broken Barrel
140|Captain Sanders' Hidden Treasure (4/4)||||10|1436
141|The Defias Brotherhood (4/7)|A|||14|1453|Master Mathias Shaw
142|The Defias Brotherhood (5/7)|A|||14|1436|Gryan Stoutmantle
143|Messenger to Westfall (1/2)|A|||14|1433|Magistrate Solomon
144|Messenger to Westfall (2/2)|A|||14|1436|Gryan Stoutmantle
145|Messenger to Darkshire (1/2)|A|||18|1433|Magistrate Solomon
146|Messenger to Darkshire (2/2)|A|||18|1431|Lord Ello Ebonlocke
147|Manhunt|A|||7|1429|Marshal Dughan
149|Ghost Hair Thread|A|||20|1431|Madame Eva
150|Murloc Poachers|A|||20|1433|Dockmaster Baren
151|Poor Old Blanchy|A|||9|1436|Verna Furlbrow
153|Red Leather Bandanas|A|||10|1436|Scout Galiaan
154|Return the Comb|A|||20|1431|Blind Mary
156|Gather Rot Blossoms|A|||20|1431|Tavernkeep Smitts
157|Deliver the Thread|A|||20|1431|Madame Eva
159|Juice Delivery|A|||20|1431|Tavernkeep Smitts
160|Note to the Mayor|A|||20|1431|Abercrombie
161|A Dark Threat Looms (3/7)|A|||16|1432|Chief Engineer Hinderweir VII
164|Deliveries to Sven|A|||17|1431|Elaine Carevin
166|The Defias Brotherhood (7/7)|A|||14|1436|Gryan Stoutmantle
167|Oh Brother. . .|A|||15|1453|Wilder Thistlenettle
168|Collecting Memories|A|||14|1453|Wilder Thistlenettle
169|Wanted: Gath'Ilzogg|A|||15|1433|Wanted: Gath'Ilzogg
171|A Warden of the Alliance|A||y|10|1453|Human Orphan
172|Children's Week|H||y|10|1454|Orphan Matron Battlewall
174|Look To The Stars (1/4)|A|||20|1431|Viktori Prism'Antras
176|Wanted: "Hogger"|A|||5|1429
177|Look To The Stars (3/4)|A|||20|1431|Blind Mary
178|Theocritus' Retrieval|A|||15
179|Dwarven Outfitters|A||||1426|Sten Stoutarm
180|Wanted: Lieutenant Fangore|A|||15|1433|Wanted: Lieutenant Fangore
181|Look To The Stars (4/4)|A|||20|1431|Viktori Prism'Antras
184|Furlbrow's Deed|A|||8
188|Tiger Mastery (4/4)||||28|1434|Ajeck Rouack
189|Bloodscalp Ears||||30|1434|Kebok
193|Panther Mastery (4/4)||||28|1434|Sir S. J. Erlgadin
197|Raptor Mastery (4/4)||||28|1434|Hemet Nesingwary
198|Supplies to Private Thorsen|A|||30|1434|Krazek
199|A Dark Threat Looms (2/7)|A|||16|1432|Suspicious Barrel
202|Colonel Kurzen|A|||30|1434|Lieutenant Doren
204|Bad Medicine|A|||30|1434|Sergeant Yohwa
205|Troll Witchery|A|||30|1434|Brother Nimetz
206|Mai'Zoth|A|||30|1434|Brother Nimetz
207|Kurzen's Mystery|A|||30|1434|Brother Nimetz
208|Big Game Hunter||||28|1434|Hemet Nesingwary
209|Skullsplitter Tusks||||37|1434|Kebok
210|Krazek's Cookery|A|||32|1434|Corporal Kaleb
211|Alas, Andorhal|A|||50|1422|Commander Ashlam Valorfist
212|A Meal Served Cold|A|||35|1453|Angus Stern
213|Hostile Takeover||||31|1434|Kebok
214|Red Silk Bandanas|A|||14|1436|Scout Riell
218|The Stolen Journal|A||||1426|Grelin Whitebeard
220|Call of Water (6/9)|H|SHAMAN||20|1413|Brine
223|Worgen in the Woods (4/4)|A|||23|1431|Calor
228|Mor'Ladim|A|||28|1431|Commander Althea Ebonlocke
230|Sven's Camp|A|||20|1431|Mound of loose dirt
231|A Daughter's Love|A|||28|1431|Watcher Ladimore
232|Errand for Apothecary Zinge (1/2)|H|||38|1458|Apothecary Zinge
233|Coldridge Valley Mail Delivery (1/2)|A||||1426|Sten Stoutarm
234|Coldridge Valley Mail Delivery (2/2)|A||||1426|Talin Keeneye
238|Errand for Apothecary Zinge (2/2)|H|||38|1458|Alessandro Luca
240|Return to Jitters|A|||17|1431|Chef Grual
243|Into the Field|H|||38|1458|Apothecary Zinge
248|Looking Further|A|||20|1433
249|Morganth|A|||20|1433|Theocritus
251|Translate Abercrombie's Note|A|||20|1431|Lord Ello Ebonlocke
252|Translation to Ello|A|||20|1431|Sirra Von'Indi
253|Bride of the Embalmer|A|||20|1431|Lord Ello Ebonlocke
256|WANTED: Chok'sul|A|||17|1432|WANTED
262|The Shadowy Figure|A|||20|1431|Sven Yorgen
264|Until Death Do Us Part|H|||12|1456|Clarice Foster
265|The Shadowy Search Continues|A|||20|1431|Madame Eva
266|Inquire at the Inn|A|||20|1431|Clerk Daltry
267|The Trogg Threat|A|||10|1432|Captain Rugelfuss
268|Return to Sven|A|||20|1431|Jitters
269|Seeking Wisdom|A|||20|1431|Sven Yorgen
271|Vyrin's Revenge (1/2)|A|||15|1432|Vyrin Swiftwind
272|Trial of the Sea Lion|A|DRUID||16|1450
274|A Dark Threat Looms (4/7)|A|||16|1437|Ashlan Stonesmirk
277|Fire Taboo|A|||20|1437|Rethiel the Greenwarden
278|A Dark Threat Looms (5/7)|A|||16|1432|Chief Engineer Hinderweir VII
279|Claws from the Deep|A|||20|1437|Karl Boran
280|A Dark Threat Looms (6/7)|A|||16|1432|Chief Engineer Hinderweir VII
282|Senir's Observations (1/2)|A||||1426|Grelin Whitebeard
286|Return the Statuette (1/2)|A|||20|1437|Half-buried Barrel
288|The Third Fleet|A|||22|1437|First Mate Fitzsimmons
289|The Cursed Crew|A|||22|1437|First Mate Fitzsimmons
290|Lifting the Curse|A|||22|1437|First Mate Fitzsimmons
291|The Reports|A||||1426|Senir Whitebeard
296|Ormer's Revenge (3/3)|A|||22|1437|Ormer Ironbraid
297|Gathering Idols|A|||13|1432|Magmar Fellhew
298|Excavation Progress Report|A|||10|1432|Prospector Ironband
299|Uncovering the Past|A|||22|1437|Prospector Whelgar
301|Report to Ironforge|A|||10|1432|Jern Hornhelm
304|A Grim Task|A|||26|1437|Longbraid the Grim
306|In Search of The Excavation Team (2/2)|A|||21|1437|Merrin Rockweaver
307|Filthy Paws|A|||9|1432|Mountaineer Stormpike
308|Distracting Jarven|A||r||1426|Jarven Thunderbrew
310|Bitter Rivals|A|||2|1426|Marleth Barleybrew
311|Return to Marleth|A|||2|1426|Unguarded Thunder Ale Barrel
312|Tundra MacGrann's Stolen Stash|A|||7|1426|Tundra MacGrann
313|The Grizzled Den|A|||4|1426|Pilot Stonegear
314|Protecting the Herd|A|||6|1426|Rudra Amberstill
315|The Perfect Stout|A|||5|1426|Rejold Barleybrew
317|Stocking Jetsteam|A|||2|1426|Pilot Bellowfiz
320|Return to Bellowfiz|A|||2|1426|Rejold Barleybrew
321|Lightforge Iron|A|||20|1437|Glorin Steelbrow
322|Blessed Arm|A|||20|1437|Glorin Steelbrow
324|The Lost Ingots|A|||20|1437|Waterlogged Chest
328|The Hidden Key|A|||30|1434|Bookie Herod's Records
329|The Spy Revealed!|A|||30|1434|Bookie Herod's Strongbox
332|Wine Shop Advert|A||||1453|Renato Gallina
333|Harlan Needs a Resupply|A||||1453|Harlan Bagley
334|Package for Thurman|A||||1453|Rema Schneider
335|A Noble Brew (1/2)|A|||25|1453|Zardeth of the Black Claw
336|A Noble Brew (2/2)|A|||25|1453|Zardeth of the Black Claw
337|An Old History Book|A|||20
338|The Green Hills of Stranglethorn||||30|1434|Barnil Stonepot
339|Chapter I||||30|1434|Barnil Stonepot
340|Chapter II||||30|1434|Barnil Stonepot
341|Chapter III||||30|1434|Barnil Stonepot
342|Chapter IV||||30|1434|Barnil Stonepot
346|Return to Kristoff|A|||20|1429|Brother Paxton
347|Rethban Ore|A|||20|1433|Foreman Oslow
348|Stranglethorn Fever||||40|1434|Fin Fizracket
349|Stranglethorn Fever|||r|32|1434|Witch Doctor Unbagwa
351|Find OOX-17/TN!||||43
353|Stormpike's Delivery|A||||1453|Grimand Elmore
354|Deaths in the Family|H|||7|1420|Coleman Farthing
357|The Lich's Identity|H|||5|1458|Bethor Iceshard
358|Graverobbers|H|||4|1420|Magistrate Sevren
361|A Letter Undelivered|H|||4|1420
362|The Haunted Mills|H|||7|1420|Coleman Farthing
365|Fields of Grief (1/2)|H|||4|1420|Deathguard Simmer
366|Return the Book|H|||5|1458|Bethor Iceshard
367|A New Plague (1/4)|H|||6|1420|Apothecary Johaan
368|A New Plague (2/4)|H|||6|1420|Apothecary Johaan
369|A New Plague (3/4)|H|||6|1420|Apothecary Johaan
373|The Unsent Letter|A|||16|1453
374|Proof of Demise|H|||5|1420|Deathguard Burgess
375|The Chill of Death|H|||7|1420|Gretchen Dedmar
376|The Damned|H|||2|1420|Novice Elreth
377|Crime and Punishment|A|||24|1431|Councilman Millstipe
378|The Fury Runs Deep|A|||25|1437|Motley Garmason
379|Slake That Thirst|H|||38|1446|Chief Engineer Bilgewhizzle
381|The Scarlet Crusade|H|||2|1420|Executor Arren
382|The Red Messenger|H|||2|1420|Executor Arren
383|Vital Intelligence|H|||2|1420|Executor Arren
384|Beer Basted Boar Ribs|A|||5|1426|Ragnar Thunderbrew
385|Crocolisk Hunting|A|||10|1432|Marek Ironheart
386|What Comes Around...|A|||22|1433|Guard Berton
388|The Color of Blood|A|||22|1453|Nikova Raskol
391|The Stockade Riots|A|||16|1453|Warden Thelwater
392|The Curious Visitor|A|||16|1453|Warden Thelwater
393|Shadow of the Past|A|||16|1453|Baros Alexston
396|An Audience with the King|A|||16|1453|Baros Alexston
398|Wanted: Maggot Eye|H|||6|1420|Wanted!
399|Humble Beginnings|A|||10|1453|Baros Alexston
400|Tools for Steelgrill|A|||2|1426|Tharek Blackstone
404|A Putrid Task|H|||4|1420|Deathguard Dillinger
405|The Prodigal Lich|H|||5|1420|Magistrate Sevren
407|Fields of Grief (2/2)|H|||4|1420|Apothecary Johaan
408|The Family Crypt|H|||7|1420|Magistrate Sevren
410|The Dormant Shade|H||r|5|1420|Lillith's Dinner Table
411|The Prodigal Lich Returns|H|||5|1420|Gunther Arcanus
412|Operation Recombobulation|A|||7|1426|Razzle Sprysprocket
413|Shimmer Stout|A|||8|1426|Rejold Barleybrew
414|Stout to Kadrell|A|||8|1426|Mountaineer Barleybrew
416|Rat Catching|A|||10|1432|Mountaineer Kadrell
417|A Pilot's Revenge|A|||8|1426|A Dwarven Corpse
418|Thelsamar Blood Sausages|A|||7|1432|Vidra Hearthstove
420|Senir's Observations (2/2)|A||||1426|Mountaineer Thalos
422|Arugal's Folly (1/5)|H|||9|1421|Dalar Dawnweaver
423|Arugal's Folly (2/5)|H|||9|1421|Dalar Dawnweaver
424|Arugal's Folly (3/5)|H|||9|1421|Dalar Dawnweaver
425|Ivar the Foul|H|||10|1421|Rane Yorick
426|The Mills Overrun|H|||6|1420|Deathguard Dillinger
429|Wild Hearts|H|||10|1421|Rane Yorick
430|Return to Quinn|H|||10|1421|Apothecary Renferrel
431|Candles of Beckoning|H||r|5|1420|Crate of Candles
437|The Dead Fields|H|||10|1421|High Executor Hadrec
439|Rot Hide Clues|H|||10|1421|Corpse Laden Boat
440|The Engraved Ring|H|||10|1421|High Executor Hadrec
441|Raleigh and the Undercity|H|||10|1420|Magistrate Sevren
442|Assault on Fenris Isle|H|||10|1421|High Executor Hadrec
443|Rot Hide Ichor|H|||10|1421|High Executor Hadrec
444|Rot Hide Origins|H|||10|1421|Apothecary Renferrel
445|Delivery to Silverpine Forest|H|||9|1420|Apothecary Johaan
446|Thule Ravenclaw|H|||10|1458|Bethor Iceshard
447|A Recipe For Death (1/3)|H|||9|1421|Apothecary Renferrel
449|The Deathstalkers' Report|H|||10|1421|Rane Yorick
450|A Recipe For Death (2/3)|H|||9|1458|Master Apothecary Faranell
451|A Recipe For Death (3/3)|H|||9|1421|Apothecary Renferrel
453|Finding the Shadowy Figure|A|||20|1431|Tavernkeep Smitts
459|The Woodland Protector (2/2)|A||||1438|Tarindrella
460|Resting in Pieces|H|||12|1421|Shallow Grave
461|The Hidden Niche|H|||12|1421|Shallow Grave
464|War Banners|A|||23|1437|Captain Stoutfist
465|Nek'rosh's Gambit|A|||23|1437|Captain Stoutfist
466|Search for Incendicite|A|||20|1426|Pilot Stonegear
469|Daily Delivery|A|||18|1437|Einar Stonegrip
470|Digging Through the Ooze|A|||19|1437|Sida
471|Apprentice's Duties|A|||18|1437|James Halloran
474|Defeat Nek'rosh|A|||23|1437|Dragonmaw Catapult
478|Maps and Runes|H|||10|1421|Dalaran Crate
479|Ambermill Investigations|H|||10|1421|Shadow Priest Allister
480|The Weaver|H|||10|1421|Shadow Priest Allister
481|Dalar's Analysis|H|||10|1421|Shadow Priest Allister
483|The Relics of Wakening|A|||4|1438|Athridas Bearmantle
484|Young Crocolisk Skins|A|||18|1437|James Halloran
485|Find OOX-09/HL!||||43
488|Zenn's Bidding|A|||4|1438|Zenn Foulhoof
489|Seek Redemption!|A|||4||Syral Bladeleaf
490|Bounty: Gnarlpine Furbolg|A|||5|1438|Sentinel Shayla Nightbreeze
491|Wand to Bethor|H|||12|1421|Dusty Shelf
492|A New Plague (4/4)|H|||6|1420|Apothecary Johaan
493|Journey to Hillsbrad Foothills|H|||19|1421|Apothecary Renferrel
496|Elixir of Suffering (1/2)|H|||19|1424|Apothecary Lydon
498|The Rescue|H|||17|1424|Krusk
499|Elixir of Suffering (2/2)|H|||19|1424|Apothecary Lydon
500|Crushridge Bounty|A|||30|1424|Marshal Redpath
501|Elixir of Pain (1/2)|H|||21|1424|Apothecary Lydon
502|Elixir of Pain (2/2)|H|||21|1424|Apothecary Lydon
503|Gol'dir|H|||29|1424|Krusk
508|Taretha's Gift|H|||29|1416|Elysa
509|Elixir of Agony (1/5)|H|||24|1424|Apothecary Lydon
510|Foreboding Plans|A|||26|1416
511|Encrypted Letter|A|||30|1416
512|Noble Deaths|A|||26|1424|Magistrate Henry Maleb
513|Elixir of Agony (2/5)|H|||24|1424|Apothecary Lydon
514|Letter to Stormpike|A|||30|1424|Loremaster Dibbs
515|Elixir of Agony (3/5)|H|||24|1458|Master Apothecary Faranell
517|Elixir of Agony (4/5)|H|||24|1424|Apothecary Lydon
519|The Crown of Will (3/5)|H|||34|1424|Melisara
520|The Crown of Will (4/5)|H|||34|1424|Melisara
521|The Crown of Will (5/5)|H|||34|1424|Melisara
522|Assassin's Contract|A|||30
523|Baron's Demise|A|||30|1424|Magistrate Henry Maleb
524|Elixir of Agony (5/5)|H|||24|1424|Apothecary Lydon
525|Further Mysteries|A|||30|1455|Prospector Stormpike
526|Lightforge Ingots|A|||20|1437|Glorin Steelbrow
529|Battle of Hillsbrad (3/7)|H|||19|1424|High Executor Darthalia
530|A Husband's Revenge|H|||10|1458|Raleigh Andrean
531|Vyrin's Revenge (2/2)|A|||15|1432|Daryl the Youngling
532|Battle of Hillsbrad (4/7)|H|||19|1424|High Executor Darthalia
533|Infiltration|H|||29|1424|Krusk
535|Valik|H|||29|1416|Henchman Valik
537|Dark Council|A|||30|1424|Magistrate Henry Maleb
540|Preserving Knowledge|A|||20|1424|Loremaster Dibbs
542|Return to Milton|A|||20|1424|Loremaster Dibbs
543|The Perenolde Tiara|A|||30|1453|Count Remington Ridgewell
544|Prison Break In|H|||30|1424|Magus Wordeen Voidglare
546|Souvenirs of Death|H|||20|1424|Deathguard Samsa
547|Humbert's Sword|H|||26|1424|Deathguard Humbert
550|Battle of Hillsbrad (7/7)|H|||19|1424|High Executor Darthalia
551|The Ensorcelled Parchment|A|||30|1416|Worn Wooden Chest
552|Helcular's Revenge (1/2)|H|||29|1424|Novice Thaivand
553|Helcular's Revenge (2/2)|H|||29|1424|Novice Thaivand
554|Stormpike's Deciphering|A|||28|1424|Loremaster Dibbs
555|Soothing Turtle Bisque|A|||28|1424|Chef Jessen
556|Stone Tokens|H|||30|1424|Keeper Bel'varil
557|Bracers of Binding|H|||30|1424|Keeper Bel'varil
559|Farren's Proof (1/3)|A|||25|1424|Lieutenant Farren Orinelle
560|Farren's Proof (2/3)|A|||25|1424|Lieutenant Farren Orinelle
563|Reassignment|A|||25|1424|Lieutenant Farren Orinelle
565|Bartolo's Yeti Fur Cloak|A|||29|1424|Bartolo Ginsetti
566|WANTED: Baron Vardus|H|||35|1424|WANTED
570|Mok'thardin's Enchantment (1/4)|H|||33|1434|Far Seer Mok'thardin
571|Mok'thardin's Enchantment (3/4)|H|||33|1434|Far Seer Mok'thardin
572|Mok'thardin's Enchantment (2/4)|H|||33|1434|Far Seer Mok'thardin
573|Mok'thardin's Enchantment (4/4)|H|||33|1434|Far Seer Mok'thardin
575|Supply and Demand||||26|1434|Drizzlik
576|Keep An Eye Out||||37|1434|Dizzy One-Eye
577|Some Assembly Required||||31|1434|Drizzlik
578|The Stone of the Tides|A|||32|1434|Baron Revilgaz
579|Stormwind Library|A||r||1453|Donyal Tovald
580|Whiskey Slim's Lost Grog||||40|1434|Whiskey Slim
581|Hunt for Yenniku|H|||30|1434|Nimboya
582|Headhunting|H|||30|1434|Nimboya
584|Bloodscalp Clan Heads|H|||30|1434|Nimboya
585|Speaking with Nezzliok|H|||30|1434|Bubbling Cauldron
586|Speaking with Gan'zulah|H|||30|1434|Bubbling Cauldron
587|Up to Snuff||||37|1434|Deeg
589|The Singing Crystals|H|||30|1434|Kin'weelay
591|The Mind's Eye|H|||30|1434|Kin'weelay
592|Saving Yenniku|H|||30|1434|Kin'weelay
593|Filling the Soul Gem|H||r||1434|Yenniku
594|Message in a Bottle (1/2)||||45
596|Bloody Bone Necklaces|H|||30|1434|Kin'weelay
598|Split Bone Necklace|H|||30|1434|Kin'weelay
600|Venture Company Mining||||30|1434|Crank Fizzlebub
601|Water Elementals|A|||32|1434|Baron Revilgaz
602|Magical Analysis|A|||32|1434|Baron Revilgaz
604|The Bloodsail Buccaneers (4/5)||||37|1434|Fleet Master Seahorn
605|Singing Blue Shards||||30|1434|Crank Fizzlebub
606|Scaring Shaky||||30|1434|"Sea Wolf" MacKinley
607|Return to MacKinley||||30|1434|"Shaky" Phillipe
609|Voodoo Dues||||30|1434|"Sea Wolf" MacKinley
610|"Pretty Boy" Duncan|A|||32|1434|Catelyn the Blade
611|The Curse of the Tides|A|||32|1434|Catelyn the Blade
613|Cracking Maury's Foot||||30|1434|"Sea Wolf" MacKinley
614|The Captain's Chest
617|Akiris by the Bundle (1/2)||||38|1434|Privateer Bloads
618|Facing Negolash
619|Enticing Negolash|||r||1434|Ruined Lifeboat
621|Zanzil's Secret||||35|1434|Crank Fizzlebub
622|Return to Corporal Kaleb|A|||32|1434|Krazek
623|Akiris by the Bundle (2/2)|A|||38|1434|Privateer Bloads
624|Cortello's Riddle (1/3)||||35|1434|Cortello's Riddle
627|Favor for Krazek|A|||32|1434|Krazek
628|Excelsior||||31|1434|Drizzlik
629|The Vile Reef|H|||30|1434|Kin'weelay
630|Message in a Bottle (2/2)||||42|1434|Princess Poobah
632|The Thandol Span (2/3)|A|||28|1437|Ebenezer Rustlocke's Corpse
635|Crystal in the Mountains||||30
637|Sully Balloo's Letter|A|||25|1417|Waterlogged Letter
639|Sigil of Strom|H|||32|1417|Zengu
640|The Broken Sigil|H|||32|1417|Zengu
641|Sigil of Thoradin|H|||32|1417|Tor'gan
642|The Princess Trapped||||30|1417|Shards of Myzrael
643|Sigil of Arathor|H|||32|1417|Zengu
644|Sigil of Trollbane|H|||32|1417|Zengu
645|Trol'kalar (1/2)|H|||32|1417|Zengu
646|Trol'kalar (2/2)|H|||32|1417|Trollbane's Tomb
647|MacKreel's Moonshine|A|||28|1417|Foggy MacKreel
651|Stones of Binding||||30|1417|Iridescent Shards
652|Breaking the Keystone||||30|1417|Stone of Inner Binding
654|Tanaris Field Sampling|H|||38|1446
656|Summoning the Princess||||30|1418|Theldurin the Lost
658|Hints of a New Plague? (2/5)|A|||30|1417|Quae
662|Deep Sea Salvage||||35|1417|First Mate Nilzlix
666|Sunken Treasure (2/5)||||35|1417|Doctor Draxlegauge
668|Sunken Treasure (3/5)||||35|1417|Doctor Draxlegauge
669|Sunken Treasure (4/5)||||35|1417|Shakes O'Breen
670|Sunken Treasure (5/5)||||35|1434|Fleet Master Seahorn
671|Foul Magics (1/2)|H|||30|1417|Tor'gan
672|Raising Spirits (1/3)|H|||29|1417|Tor'gan
673|Foul Magics (2/2)|H|||35|1417|Tor'gan
674|Raising Spirits (2/3)|H|||29|1417|Tor'gan
680|The Real Threat|H|||30|1417|Korin Fel
682|Stromgarde Badges|A|||30|1417|Captain Nials
683|Sara Balloo's Plea|A|||25|1455|Sara Balloo
684|Wanted! Marez Cowl|A|||30|1417|Wanted Board
685|Wanted! Otto and Falconcrest|A|||30|1417|Wanted Board
689|A King's Tribute (2/3)|A|||25|1455|Grand Mason Marblesten
691|Worth Its Weight in Gold|A|||30|1417|Apprentice Kryten
692|The Lost Fragments||||30|1418|Theldurin the Lost
693|Wand over Fist|A|||30|1417|Skuerto
694|Trelane's Defenses||||30
695|An Apprentice's Enchantment|A|||30|1417|Apprentice Kryten
696|Attack on the Tower|A|||30|1417|Skuerto
697|Malin's Request (2/2)|A|||30|1417|Skuerto
698|Lack of Surplus (1/2)|H|||35|1435|Dar
699|Lack of Surplus (2/2)|H|||35|1435|Tok'Kar
701|Guile of the Raptor (1/3)|H|||29|1417|Tor'gan
702|Guile of the Raptor (2/3)|H|||29|1417|Tor'gan
703|Barbecued Buzzard Wings||||33|1418|Rigglefuzz
704|Agmond's Fate|A|||30|1432|Prospector Ironband
705|Pearl Diving||||30|1418|Rigglefuzz
706|Fiery Blaze Enchantments|A|||40|1418|Sigrun Ironhew
708|The Black Box|A|||30
709|Solution to Doom||||30|1418|Theldurin the Lost
710|Study of the Elements: Rock (1/3)||||35|1418|Lotwil Veriatus
711|Study of the Elements: Rock (2/3)||||35|1418|Lotwil Veriatus
712|Study of the Elements: Rock (3/3)||||35|1418|Lotwil Veriatus
713|Coolant Heads Prevail||||35|1418|Lotwil Veriatus
714|Gyro... What?||||35|1418|Lotwil Veriatus
715|Liquid Stone||||35|1418|Lucien Tosselwrench
716|Stone Is Better than Cloth||||35|1418|Lucien Tosselwrench
717|Tremors of the Earth (2/2)|A|||40|1418|Garek
718|Mirages|A|||35|1418|Sigrun Ironhew
719|A Dwarf and His Tools|A|||35|1418|Prospector Ryedol
722|Amulet of Secrets|A|||35|1418|Hammertoe Grez
723|Prospect of Faith (1/2)|A|||35|1418|Hammertoe Grez
724|Prospect of Faith (2/2)|A|||35|1418|Prospector Ryedol
725|Passing Word of a Threat (1/2)|A|||35|1455|Historian Karnik
727|To Ironforge for Yagyin's Digest|A|||30|1418|Theldurin the Lost
728|To the Undercity for Yagyin's Digest|H|||30|1418|Theldurin the Lost
732|Tremors of the Earth (1/2)|A|||40|1418|Garek
733|Scrounging|A|||35|1418|Sigrun Ironhew
735|The Star, the Hand and the Heart|A|||30|1455|Gerrig Bonegrip
736|The Star, the Hand and the Heart|H|||30|1458|Keeper Bel'dugur
741|The Absent Minded Prospector (3/5)|A|||15|1439|Archaeologist Hollee
743|Dangers of the Windfury|H|||5|1412|Ruul Eagletalon
744|Preparation for Ceremony|H|||7|1456|Eyahn Eagletalon
746|Dwarven Digging|H|||6|1412|Baine Bloodhoof
747|The Hunt Begins|H||||1412|Grull Hawkwind
748|Poison Water|H|||4|1412|Mull Thunderhorn
750|The Hunt Continues|H||||1412|Grull Hawkwind
751|The Ravaged Caravan (2/2)|H|||5||Sealed Supply Crate
753|A Humble Task (2/2)|H||||1412|Greatmother Hawkwind
754|Winterhoof Cleansing|H|||4|1412|Mull Thunderhorn
756|Thunderhorn Totem|H|||4|1412|Mull Thunderhorn
757|Rite of Strength|H||||1412|Seer Graytongue
758|Thunderhorn Cleansing|H|||4|1412|Mull Thunderhorn
759|Wildmane Totem|H|||4|1412|Mull Thunderhorn
760|Wildmane Cleansing|H|||4|1412|Mull Thunderhorn
761|Swoop Hunting|H|||4|1412|Harken Windtotem
762|An Ambassador of Evil|A|||35|1455|Historian Karnik
763|Rites of the Earthmother (2/3)|H||||1412|Chief Hawkwind
765|Supervisor Fizsprocket|H|||5|1412|Morin Cloudstalker
766|Mazzranache|H|||5|1412|Maur Raincaller
768|Gathering Leather|H|||4|1456|Veren Tallstrider
769|Kodo Hide Bag|H|||5|1456|Veren Tallstrider
770|The Demon Scarred Cloak|H|||6
771|Rite of Vision (2/3)|H|||3|1412|Zarlman Two-Moons
772|Rite of Vision (3/3)|H|||3|1412|Zarlman Two-Moons
776|Rites of the Earthmother (3/3)|H|||3|1456|Cairne Bloodhoof
777|This Is Going to Be Hard (2/3)||||35|1418|Lucien Tosselwrench
778|This Is Going to Be Hard (3/3)||||35|1418|Lotwil Veriatus
779|Seal of the Earth|||r|40||Seal of the Earth
780|The Battleboars|H||||1412|Grull Hawkwind
781|Attack on Camp Narache|H||||1412|Dirt-stained Map
782|Broken Alliances (1/2)|H|||40|1418|Gorn
789|Sting of the Scorpid|H||||1411|Gornek
790|Sarkoth (1/2)|H||||1411|Hana'zua
791|Carry Your Weight|H|||4|1411|Furl Scornbrow
793|Broken Alliances (2/2)|H|||40|1418|Gorn
794|Burning Blade Medallion|H||||1411|Zureetha Fargaze
795|Seal of the Earth|||r|40||Seal of the Earth
806|Dark Storms|H|||4|1411|Orgnil Soulscar
808|Minshina's Skull|H|||4|1411|Master Gadrin
812|Need for a Cure|H|||7|1411|Rhinag
813|Finding the Antidote|H||r|7|1454|Kor'ghan
815|Break a Few Eggs|H|||6|1411|Cook Torka
816|Lost But Not Forgotten|H|||8|1411|Misha Tor'kren
817|Practical Prey|H|||5|1411|Vel'rin Fang
818|A Solvent Spirit|H|||5|1411|Master Vornal
819|Chen's Empty Keg (1/3)|H|||11|1413|Chen's Empty Keg
821|Chen's Empty Keg (2/3)|H|||11|1413|Brewmaster Drohn
822|Chen's Empty Keg (3/3)|H||r|11|1413|Brewmaster Drohn
824|Je'neu of the Earthen Ring|H|||23|1440|Mastok Wrilehiss
825|From The Wreckage....|H|||3|1411|Gar'Thok
826|Zalazane|H|||4|1411|Master Gadrin
827|Skull Rock|H|||4|1411|Margoz
829|Neeru Fireblade|H|||4|1411|Margoz
830|The Admiral's Orders (1/2)|H
831|The Admiral's Orders (2/2)|H||||1411|Gar'Thok
832|Burning Shadows|H|||4
834|Winds in the Desert||||7|1411|Rezlak
840|Conscript of the Horde|H|||10|1411|Takrin Pathseeker
841|Another Power Source?|H||r|38|1446|Chief Engineer Bilgewhizzle
842|Crossroads Conscription|H|||10|1413|Kargal Battlescar
843|Gann's Reclamation|H|||17|1413|Gann Stonespire
844|Plainstrider Menace|H|||10|1413|Sergra Darkthorn
845|The Zhevra|H|||10|1413|Sergra Darkthorn
846|Revenge of Gann (1/2)|H|||17|1413|Gann Stonespire
848|Fungal Spores|H|||10||Apothecary Helbrim
849|Revenge of Gann (2/2)|H|||17|1413|Gann Stonespire
850|Kolkar Leaders|H|||11|1413|Regthar Deathgate
851|Verog the Dervish|H|||11|1413|Regthar Deathgate
852|Hezrul Bloodmark|H|||11|1413|Regthar Deathgate
853|Apothecary Zamah|H|||10|1413|Apothecary Helbrim
855|Centaur Bracers|H|||9|1413|Regthar Deathgate
857|The Tear of the Moons|H|||22|1413|Feegly the Exiled
858|Ignition||||13|1413|Wizzlecrank's Shredder
861|The Hunter's Way|H|||10|1412|Skorn Whitecloud
862|Dig Rat Stew|H|||15|1413|Grub
864|Return to Apothecary Zinge|H|||38|1446|Chief Engineer Bilgewhizzle
865|Raptor Horns||||13||Mebok Mizzyrix
866|Root Samples||||9|1413|Mebok Mizzyrix
867|Harpy Raiders|H|||12|1413|Darsok Swiftdagger
868|Egg Hunt|H|||17|1413|Korran
869|Raptor Thieves|H|||9|1413|Gazrog
872|The Disruption Ends|H|||9|1413|Thork
873|Isha Awak|H|||10|1413|Mahren Skyseer
875|Harpy Lieutenants|H|||12|1413|Darsok Swiftdagger
876|Serena Bloodfeather|H|||12|1413|Darsok Swiftdagger
877|The Stagnant Oasis|H|||10|1413|Tonga Runetotem
879|Betrayal from Within (1/2)|H|||17|1413|Mangletooth
880|Altered Beings|H|||10|1413|Tonga Runetotem
881|Echeyakee|H|||10|1413|Sergra Darkthorn
882|Ishamuhale|H|||10|1413|Jorn Skyseer
883|Lakota'mani|H|||10|1413
884|Owatanka|H|||10|1413
885|Washte Pawne|H|||10|1413
888|Stolen Booty||||9|1413|Gazlowe
889|Spirit of the Wind|H||r|14|1413|Mangletooth
890|The Missing Shipment (1/2)||||9|1413|Gazlowe
891|The Guns of Northwatch|H|||13|1413|Captain Thalo'thas Brightsun
892|The Missing Shipment (2/2)||||9|1413|Wharfmaster Dizzywig
893|Weapons of Choice|H|||17|1413|Tatternack Steelforge
894|Samophlange (1/4)||||10|1413|Sputtervalve
895|WANTED: Baron Longshore||||11|1413|WANTED
896|Miner's Fortune||||13|1413|Wharfmaster Dizzywig
897|The Harvester|H|||10
899|Consumed by Hatred|H|||14|1413|Mankrik
901|Samophlange (3/4)||||10|1413|Control Console
902|Samophlange (4/4)||||10|1413|Control Console
903|Prowlers of the Barrens|H|||10|1413|Sergra Darkthorn
905|The Angry Scytheclaws|H|||10|1413|Sergra Darkthorn
906|Betrayal from Within (2/2)|H|||17|1413|Mangletooth
907|Enraged Thunder Lizards|H|||10|1413|Jorn Skyseer
908|Amongst the Ruins -- Might not exist //Braghe|H|||21|1440|Je'neu Sancrea
913|Cry of the Thunderhawk|H|||10|1413|Jorn Skyseer
914|Leaders of the Fang|H|||10|1456|Nara Wildmane
916|Webwood Venom|A|||3|1438|Gilshalan Windwalker
917|Webwood Egg|A||||1438|Gilshalan Windwalker
918|Timberling Seeds|A|||4|1438|Denalan
919|Timberling Sprouts|A|||4|1438|Denalan
921|Crown of the Earth (1/6)|A||||1438|Tenaron Stormgrip
922|Rellian Greenspyre|A|||4|1438|Denalan
923|Tumors / Mossy Tumors|A|||4|1457|Rellian Greenspyre
924|The Demon Seed|H|||9|1413|Ak'Zeloth
927|The Moss-twined Heart|A|||5|1457
928|Crown of the Earth (2/6)|A||||1438|Tenaron Stormgrip
929|Crown of the Earth (3/6)|A||||1438|Corithras Moonrage
930|The Glowing Fruit|A|||4|1438|Strange Fruited Plant
931|The Shimmering Frond|A|||4|1438|Strange Fronded Plant
932|Twisted Hatred|A|||4|1438|Tallonkai Swiftroot
933|Crown of the Earth (4/6)|A||||1438|Corithras Moonrage
934|Crown of the Earth (5/6)|A
935|Crown of the Earth (6/6)|A||||1438|Corithras Moonrage
937|The Enchanted Glade|A|||6|1438|Sentinel Arynia Cloudsbreak
939|Flute of Xavaric|A|||49
940|Teldrassil|A|||6|1438
941|Planting the Heart|A|||9|1438|Denalan
942|The Absent Minded Prospector (4/5)|A|||15|1457|Chief Archaeologist Greywhisker
943|The Absent Minded Prospector (5/5)|A|||15|1437|Archaeologist Flagongut
944|The Master's Glaive|A|||12|1439|Onu
947|Cave Mushrooms|A|||12|1439|Barithras Moonshade
949|The Twilight Camp|A|||12|1439|Scrying Bowl
950|Return to Onu|A|||12|1439|Twilight Tome
951|Mathystra Relics|A|||12|1439|Onu
952|Grove of the Ancients|A|||6|1457|Arch Druid Fandral Staghelm
955|Bashal'Aran (2/4)|A|||7|1439|Asterion
956|Bashal'Aran (3/4)|A|||7|1439|Asterion
957|Bashal'Aran (4/4)|A|||7|1439|Asterion
958|Tools of the Highborne|A|||9|1439|Thundris Windweaver
959|Trouble at the Docks||||14|1413|Crane Operator Bigglefuzz
960|Onu is meditating|A||r||1439|Onu
961|Onu is meditating|A||r||1439|Onu
962|Serpentbloom|H|||14|1456|Apothecary Zamah
963|For Love Eternal|A|||11|1439|Cerellean Whiteclaw
964|Skeletal Fragments|H|||55|1420|Apothecary Dithers
966|The Tower of Althalaxx (2/9)|A|||13|1439|Balthule Shadowstrike
967|The Tower of Althalaxx (3/9)|A|||13|1439|Balthule Shadowstrike
968|The Powers Below|A|||10
969|Luck Be With You||||55|1452|Witch Doctor Mau'ari
970|The Tower of Althalaxx (4/9)|A|||13|1440|Delgren the Purifier
971|Knowledge in the Deeps|A|||10|1455|Gerrig Bonegrip
973|The Tower of Althalaxx (5/9)|A|||13|1440|Delgren the Purifier
974|Finding the Source||||51|1449|Krakle
975|Cache of Mau'ari||||55|1452|Witch Doctor Mau'ari
977|Are We There, Yeti? (2/3)||||52|1452|Umi Rumplesnicker
978|Moontouched Wildkin|A|||52|1438|Erelas Ambersky
982|Deep Ocean, Vast Sea|A|||13|1439|Gorbold Steelhand
983|Buzzbox 827|A|||7|1439|Wizbang Cranktoggle
986|A Lost Master (1/2)|A|||10|1439|Terenthis
992|Gadgetzan Water Survey||||38|1446|Senior Surveyor Fizzledowser
996|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
997|Denalan's Earth|A|||4|1438|Syral Bladeleaf
998|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
1001|Buzzbox 411|A|||7|1439|Buzzbox 827
1002|Buzzbox 323|A|||7|1439|Buzzbox 411
1003|Buzzbox 525|A|||7|1439|Buzzbox 323
1007|The Ancient Statuette|A|||19|1440|Talen
1008|The Zoram Strand|A|||14|1440|Shindrell Swiftfire
1009|Ruuzel|A|||20|1440|Talen
1010|Bathran's Hair|A|||20|1440|Orendil Broadleaf
1011|Forsaken Diseases|A|||24|1440|Kayneth Stillwind
1013|The Book of Ur|H|||16|1458|Keeper Bel'dugur
1014|Arugal Must Die|H|||18|1421|Dalar Dawnweaver
1016|Elemental Bracers / Retaking Mystral Lake|A|||20|1440|Sentinel Velene Starstrike
1017|Mage Summoner|A|||20|1440|Sentinel Velene Starstrike
1020|Orendil's Cure|A|||20|1440|Orendil Broadleaf
1023|Raene's Cleansing (2/11) / The Lost Gem|A|||18|1440|Teronis' Corpse
1024|Raene's Cleansing (3/11) / Dryad Delivery|A|||18|1440|Raene Wolfrunner
1026|Raene's Cleansing (4/11) / Search the Bole|A|||18|1440|Shael'dryn
1027|Raene's Cleansing (5/11) / Playing Possum|A|||18|1440|Shael'dryn
1028|Raene's Cleansing (6/11)|A|||18|1440|Shael'dryn
1029|Raene's Cleansing (8/11) / Return to Raene|A|||18|1440|Shael'dryn
1030|Raene's Cleansing (9/11) / Dartol's Rod|A|||18|1440|Raene Wolfrunner
1031|The Branch of Cenarius|A|||26|1440|Anilia
1032|Satyr Slaying!|A|||26|1440|Illiyana
1033|Elune's Tear|A|||20|1440|Pelturas Whitemoon
1034|The Ruins of Stardust|A|||20|1440|Pelturas Whitemoon
1035|Fallen Sky Lake|A|||20|1440|Pelturas Whitemoon
1038|Velinde's Effects|A|||25|1457|Thyn'tel Bladeweaver
1045|Raene's Cleansing (10/11) / A New Adornment|A|||18|1440|Krolg
1046|Raene's Cleansing (11/11) / True Power of the Rod|A|||18|1440|Krolg
1049|Compendium of the Fallen|H|||28|1456|Sage Truthseeker
1050|Mythology of the Titans|A|||28|1455|Librarian Mae Paledust
1051|Vorrel's Revenge|H|||25||Vorrel Sengutz
1052|Down the Scarlet Path (2/2)|A|||34|1443|Brother Anton
1054|Culling the Threat|A|||18|1440|Raene Wolfrunner
1058|Jin'Zil's Forest Magic|H|||20|1442|Witch Doctor Jin'Zil
1060|Letter to Jin'Zil|H|||15|1413|Darsok Swiftdagger
1065|Journey to Tarren Mill|H|||13|1456|Apothecary Zamah
1066|Blood of Innocents|H|||13|1424|Apothecary Lydon
1067|Return to Thunder Bluff|H|||13|1424|Apothecary Lydon
1069|Deepmoss Spider Eggs||||15|1413|Mebok Mizzyrix
1073|Ineptitude + Chemicals = Fun (1/2)|A|||17|1455|Lomac Gearstrip
1074|Ineptitude + Chemicals = Fun (2/2)|A|||17|1455|Lomac Gearstrip
1076|Devils in Westfall|A|||17|1453|Collin Mauren
1077|Special Delivery for Gaxim|A|||17|1453|Collin Mauren
1078|Retrieval for Mauren|A|||17|1453|Collin Mauren
1079|Covert Ops - Alpha|A|||17|1442|Gaxim Rustfizzle
1080|Covert Ops - Beta|A|||17|1442|Gaxim Rustfizzle
1083|Enraged Spirits|A|||20|1442|Kaela Shadowspear
1084|Wounded Ancients|A|||22|1442|Kaela Shadowspear
1086|The Flying Machine Airport|H|||13|1456|Apothecary Zamah
1088|Ordanus|H|||20|1442|Braelyn Firehand
1089|The Den|H|||20|1442|Braelyn Firehand
1091|Kaela's Update|A|||17|1442|Gaxim Rustfizzle
1092|Gerenzo's Orders (2/2)||||17|1442|Piznik
1093|Super Reaper 6000||||16|1442|Ziz Fizziks
1094|Further Instructions (1/2)||||16|1442|Ziz Fizziks
1096|Gerenzo Wrenchwhistle||||16|1442|Ziz Fizziks
1100|Lonebrow's Journal|A|||29|1441|Henrig Lonebrow's Journal
1101|The Crone of the Kraul|A|||29|1444|Falfindel Waywarder
1102|A Vengeful Fate|H|||29|1456|Auld Stonespire
1103|Call of Water (Water Sapta)|H|SHAMAN|r|20|1421|Tiev Mordune
1104|Salt Flat Venom||||28|1441|Fizzle Brassbolts
1105|Hardened Shells||||28|1441|Wizzle Brassbolts
1106|Martek the Exiled||||26|1441|Fizzle Brassbolts
1107|Encrusted Tail Fins||||28|1441|Wizzle Brassbolts
1108|Indurium||||28|1418|Martek the Exiled
1109|Going, Going, Guano!|H|||30|1458|Master Apothecary Faranell
1110|Rocket Car Parts||||28|1441|Kravel Koalbeard
1111|Wharfmaster Dizzywig||||30|1441|Kravel Koalbeard
1112|Parts for Kravel||||30|1413|Wharfmaster Dizzywig
1113|Hearts of Zeal|H|||30|1458|Master Apothecary Faranell
1114|Delivery to the Gnomes||||30|1441|Kravel Koalbeard
1116|Dream Dust in the Swamp||||30|1434|Krazek
1117|Rumors for Kravel||||30|1434|Krazek
1118|Back to Booty Bay||||35|1441|Kravel Koalbeard
1119|Zanzil's Mixture and a Fool's Stout||||35|1434|Crank Fizzlebub
1120|Get the Gnomes Drunk||||35|1441|Kravel Koalbeard
1121|Get the Goblins Drunk||||35|1441|Kravel Koalbeard
1122|Report Back to Fizzlebub||||35|1441|Kravel Koalbeard
1124|Wasteland||||54|1450|Rabine Saturna
1126|Hive in the Tower||||54|1451|Layo Starstrike
1131|Steelsnap|H|||20|1456|Melor Stonehoof
1134|Pridewings of Stonetalon|A|||18|1440|Shindrell Swiftfire
1135|Highperch Venom|A|||25|1445|Fiora Longears
1136|Frostmaw|H|||26|1456|Melor Stonehoof
1138|Fruit of the Sea|A|||15|1439|Gubber Blump
1139|The Lost Tablets of Will|A|||35|1455|Advisor Belgrum
1141|The Family and the Fishing Pole|A|||10|1439|Gubber Blump
1142|Mortality Wanes|A|||25|1457|Heralath Fallowbrook
1143|The Tower of Althalaxx (8/9)|A|||13|1439|Balthule Shadowstrike
1145|The Swarm Grows (1/3)|H|||29|1413|Korran
1146|The Swarm Grows (2/3)|H|||29|1454|Belgrom Rockmaul
1148|Parts of the Swarm (1/2)|H|||28|1441
1150|Test of Endurance|H|||25|1441|Dorn Plainstalker
1151|Test of Strength|H|||25|1441|Dorn Plainstalker
1153|A New Ore Sample|H|||25|1413|Tatternack Steelforge
1154|Test of Lore (2/6)|H|||25|1442|Braug Dimspirit
1160|Test of Lore (5/6)|H|||28|1458|Parqual Fintallas
1164|To Steal From Thieves|H|||27|1458|Genavie Callow
1166|Overlord Mok'Morokk's Concern|H|||38|1445|Overlord Mok'Morokk
1169|Identifying the Brood|H|||38|1445|Draz'Zilb
1176|Load Lightening||||29|1441|Pozzik
1177|Hungry!||||32|1445|Mudcrush Durtfeet
1179|The Brassbolts Brothers|A|||28|1455|Pilot Longbeard
1182|Goblin Sponsorship (4/5)||||29|1434|Baron Revilgaz
1183|Goblin Sponsorship (5/5)||||29|1434|Baron Revilgaz
1187|Razzeric's Tweaking||||29|1441|Razzeric
1188|Safety First (1/2)||||29|1441|Razzeric
1189|Safety First (2/2)||||29|1446|Shreev
1192|Indurium Ore|||r|29|1441|Pozzik
1193|A Broken Trap|||r|56||Broken Trap
1194|Rizzle's Schematics||||29|1441|Rizzle's Unguarded Plans
1195|The Sacred Flame (1/3)|H|||20|1456|Zangen Stonehoof
1196|The Sacred Flame (2/3)|H|||20|1456|Zangen Stonehoof
1197|The Sacred Flame (3/3)|H|||20|1441|Rau Cliffrunner
1199|Twilight Falls|A|||20|1457|Argent Guard Manados
1200|Blackfathom Villainy|A|||18||Argent Guard Thaelrid
1202|The Theramore Docks|H|||30|1445|Nazeer Bloodpike
1203|Jarl Needs a Blade||||30|1445|"Swamp Eye" Jarl
1204|Mudrock Soup and Bugs|A|||33|1445|Morgan Stern
1205|Deadmire|H|||35|1456|Melor Stonehoof
1206|Jarl Needs Eyes||||30|1445|"Swamp Eye" Jarl
1218|Soothing Spices||||30|1445|"Swamp Eye" Jarl
1219|The Orc Report|A|||30|1445|Loose Dirt
1220|Captain Vimes|A|||30|1445|Theramore Lieutenant
1221|Blueleaf Tubers||||20|1413|Mebok Mizzyrix
1238|The Lost Report|H|||30|1445|Loose Dirt
1239|The Severed Head|H|||30|1445|Loose Dirt
1240|The Troll Witchdoctor|H|||30|1445|Nazeer Bloodpike
1241|The Missing Diplomat (2/17)|A|||28|1453|Bishop DeLavey
1242|The Missing Diplomat (3/17)|A|||28|1453|Jorgen
1243|The Missing Diplomat (4/17)|A|||28|1453|Elling Trias
1244|The Missing Diplomat (5/17)|A|||28|1431|Watcher Backus
1245|The Missing Diplomat (6/17)|A|||28|1431|Watcher Backus
1251|The Black Shield (1/4)|H|||30|1445|Black Shield
1252|Lieutenant Paval Reethe (1/2)|A|||30|1445|Theramore Guard Badge
1253|The Black Shield (1/3)|A|||30|1445|Black Shield
1258|... and Bugs|A|||33|1445|Morgan Stern
1261|Marg Speaks|H|||30|1434|Bubbling Cauldron
1262|Report to Zor|H|||30|1445|Nazeer Bloodpike
1269|Lieutenant Paval Reethe|H|||30|1445|Theramore Guard Badge
1275|Researching the Corruption|A|||18|1439|Gershala Nightwhisper
1276|The Black Shield|H|||30|1445|Krog
1288|Vimes's Report||||30
1318|Unfinished Gordok Business||||56
1319|The Black Shield (2/3)|A|||30|1445|Captain Garran Vimes
1321|The Black Shield (2/4)|H|||30|1445|Krog
1322|The Black Shield (3/4)|H|||30|1445|Do'gol
1338|Stormpike's Order|A|||9|1432|Mountaineer Stormpike
1358|Sample for Helbrim|H|||10|1458|Apothecary Zinge
1359|Zinge's Delivery|H|||10|1421|Apothecary Renferrel
1360|Reclaimed Treasures|A|||33|1455|Krom Stoutarm
1364|Mazen's Behest (2/2)|A|||37|1453|Acolyte Dellis
1365|Khan Dez'hepah|H|||30|1443|Felgur Twocuts
1366|Centaur Bounty|H|||30|1443|Felgur Twocuts
1369|Broken Tears||||30|1443|Warug
1370|Stealing Supplies||||30|1443|Uthek the Wise
1371|Gizmo for Warug||||30|1443|Warug
1373|Ongeku||||30|1443|Uthek the Wise
1374|Khan Jehn||||30
1375|Khan Shaka||||30
1380|Khan Hratha||||30
1381|Khan Hratha||||30
1383|Nothing But The Truth (2/4)|H|||37|1431|Apothecary Faustin
1384|Raid on the Kolkar|A|||30|1443|Uthek the Wise
1387|Centaur Bounty|A|||30|1443|Corporal Melkins
1388|Nothing But The Truth (3/4)|H|||37|1431|Apothecary Faustin
1389|Draenethyst Crystals||||30|1435|Magtoor
1391|Nothing But The Truth (4/4)|H|||37|1431|Deathstalker Zraedus
1392|Noboru the Cudgel||||29
1395|Supplies for Nethergarde|A|||40|1431|Watchmaster Sorigal
1398|Driftwood|A|||30|1435|Watcher Biggs
1419|Coyote Thieves|H|||30|1418|Neeka Bloodscar
1420|Report to Helgrum|H|||30|1418|Neeka Bloodscar
1421|The Lost Caravan|A|||30|1435|Watcher Biggs
1423|The Lost Supplies|A||r|30||Scattered Crate
1424|Pool of Tears|H|||38|1435|Fel'zerul
1425|Deliver the Shipment|A|||30|1435|Watcher Biggs
1429|The Atal'ai Exile|H|||38|1435|Fel'zerul
1430|Fresh Meat|H|||35|1435|Dar
1435|The Burning of Spirits|H|||25|1443|Maurin Bonesplitter
1439|Search for Tyranis|A|||30|1443|Dalinda Malem
1442|Seeking the Kor Gem|A|PALADIN|r|20|1439|Thundris Windweaver
1445|The Temple of Atal'Hakkar|H|||38|1435|Fel'zerul
1446|Jammal'an the Prophet||||38|1425|Atal'ai Exile
1452|Rhapsody's Kalimdor Kocktail|A|||38|1425|Rhapsody Shindigger
1456|The Karnitol Shipwreck (3/4)|A|||30|1443|Kreldig Ungor
1457|The Karnitol Shipwreck (4/4)|A|||30|1443|Kreldig Ungor
1458|Reagents for Reclaimers Inc. (1/4)|A|||30|1443|Kreldig Ungor
1459|Reagents for Reclaimers Inc. (2/4)|A|||30|1443|Kreldig Ungor
1465|Vahlarriel's Search (2/3)|A|||30|1443|Malem Chest
1466|Reagents for Reclaimers Inc. (3/4)|A|||30|1443|Kreldig Ungor
1467|Reagents for Reclaimers Inc. (4/4)|A|||30|1443|Kreldig Ungor
1469|Rhapsody's Tale|A|||38|1425|Rhapsody Shindigger
1470|Piercing the Veil|H|WARLOCK|||1420|Venya Marthand
1471|The Binding (Voidwalker)|H|WARLOCK||10|1458|Carendin Halgar
1473|Creature of the Void|H|WARLOCK||10|1458|Carendin Halgar
1474|The Binding (Succubus)|H|WARLOCK||20|1458|Carendin Halgar
1475|Into The Temple of Atal'Hakkar|A|||38|1453|Brohann Caskbelly
1476|Hearts of the Pure|H|WARLOCK||20|1458|Godrick Farsan
1480|The Corrupter (1/5)|H|||25
1481|The Corrupter (2/5)|H|||25|1443|Maurin Bonesplitter
1482|The Corrupter (3/5)|H|||25|1443|Maurin Bonesplitter
1485|Vile Familiars|H|WARLOCK|||1411|Ruzan
1486|Deviate Hides||||13|1413|Nalpak
1489|Hamuul Runetotem|H|||10|1413|Tonga Runetotem
1491|Smart Drinks||||13|1413|Mebok Mizzyrix
1492|Wharfmaster Dizzywig|H|||9|1413|Apothecary Helbrim
1498|Path of Defense|H|WARRIOR||10|1413|Uzzek
1501|Creature of the Void|H|WARLOCK||10|1454|Gan'rul Bloodeye
1503|Forged Steel|H|WARRIOR||10|1413|Thun'grim Firegaze
1504|The Binding (Voidwalker)|H|WARLOCK||10|1454|Gan'rul Bloodeye
1511|Ken'zigla's Draught|H|WARLOCK||20|1442|Ken'zigla
1512|Love's Gift|H|WARLOCK||20|1413|Grunt Dogran
1513|The Binding (Succubus)|H|WARLOCK||20|1454|Gan'rul Bloodeye
1514|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
1515|Dogran's Captivity|H|WARLOCK||20|1413|Grunt Logmar
1516|Call of Earth (1/3)|H|SHAMAN||4|1411|Canaga Earthcaller
1517|Call of Earth (2/3)|H|SHAMAN||4|1411|Canaga Earthcaller
1518|Call of Earth (3/3)|H|SHAMAN||4|1411|Minor Manifestation of Earth
1519|Call of Earth (1/3)|H|SHAMAN||4|1412|Seer Ravenfeather
1520|Call of Earth (2/3)|H|SHAMAN||4|1412|Seer Ravenfeather
1521|Call of Earth (3/3)|H|SHAMAN||4|1412|Minor Manifestation of Earth
1524|Call of Fire (2/5)|H|SHAMAN||10|1413|Kranal Fiss
1525|Call of Fire (3/5)|H|SHAMAN||10|1411|Telf Joolam
1526|Call of Fire (4/5)|H|SHAMAN||10|1411|Telf Joolam
1527|Call of Fire (5/5)|H|SHAMAN||10|1411|Brazier of the Dormant Flame
1534|Call of Water (5/9)|H|SHAMAN||20|1413|Brine
1535|Call of Water (3/9)|H|SHAMAN||20|1413|Brine
1536|Call of Water (4/9)|H|SHAMAN||20|1413|Brine
1578|Supplying the Front|A||||1455|Tormus Deepforge
1579|Gaffer Jacks|A|||10|1439|Wizbang Cranktoggle
1580|Electropellers|A|||10|1439|Wizbang Cranktoggle
1581|Elixirs for the Bladeleafs|A|||4|1438|Syral Bladeleaf
1582|Moonglow Vest|A|||8|1457|Lotherias
1598|The Stolen Tome|A|WARLOCK|||1429|Drusilla La Salle
1599|Beginnings|A|WARLOCK|||1426|Alamar Grimm
1618|Gearing Redridge|A||||1455|Tormus Deepforge
1642|The Tome of Divinity (3/10)|A|PALADIN||12|1453
1644|The Tome of Divinity (5/10)|A|PALADIN||12|1453|Stephanie Turner
1645|The Tome of Divinity (1a/8)|A|PALADIN||12|1455|Tiza Battleforge
1646|The Tome of Divinity (1b/8)|A|PALADIN||12
1648|The Tome of Divinity (3/8)|A|PALADIN||12|1455|John Turner
1649|The Tome of Valor (1/4)|A|PALADIN||20|1453
1654|The Test of Righteousness (2/3)|A|PALADIN||20|1426|Jordan Stilwell
1655|Bailor's Ore Shipment|A|PALADIN|r|20|1432|Bailor Stonehand
1656|A Task Unfinished|H||||1412|Antur Fallow
1657|Stinking Up Southshore|H||y|25|1420|Darkcaller Yanka
1665|Bartleby's Mug|A|WARRIOR||10|1453|Bartleby
1667|Dead-tooth Jack|A|WARRIOR||10|1429|Marshal Haggard
1678|Vejrek|A|WARRIOR||10|1455|Muren Stormpike
1681|Ironband's Compound|A|WARRIOR||10|1455|Tormus Deepforge
1683|Vorlus Vilehoof|A|WARRIOR||10|1457|Elanaria
1686|The Shade of Elura|A|WARRIOR||10|1457|Elanaria
1688|Surena Caledon|A|WARLOCK||10|1453|Gakin the Darkbinder
1689|The Binding (Voidwalker)|A|WARLOCK||10|1453|Gakin the Darkbinder
1692|Smith Mathiel|A|WARRIOR||10|1457|Elanaria
1700|Grimand Elmore|A|WARRIOR||20|1453|Furen Longbeard
1701|Fire Hardened Mail|A|WARRIOR||20|1453|Furen Longbeard
1702|The Shieldsmith|A|WARRIOR||20|1433|Yorus Barleybrew
1703|Mathiel|A|WARRIOR||20|1453|Furen Longbeard
1704|Klockmort Spannerspan|A|WARRIOR||20|1453|Furen Longbeard
1705|Burning Blood|A|WARRIOR||20|1453|Grimand Elmore
1707|Water Pouch Bounty||||40|1446|Spigot Operator Luglunket
1708|Iron Coral|A|WARRIOR||20|1455|Klockmort Spannerspan
1710|Sunscorched Shells|A|WARRIOR||20|1457|Mathiel
1712|Cyclonian||WARRIOR||30|1416|Bath'rah the Windwatcher
1713|The Summoning||WARRIOR||30|1416|Bath'rah the Windwatcher
1714|Essence of the Exile||WARRIOR|r|30|1416|Bath'rah the Windwatcher
1738|Heartswood|A|WARLOCK||20|1413|Takar the Seer
1739|The Binding (Succubus)|A|WARLOCK||20|1453|Gakin the Darkbinder
1740|The Orb of Soran'ruk||WARLOCK||20|1413|Doan Karhan
1779|The Tome of Divinity (5/8)|A|PALADIN||12|1455|Tiza Battleforge
1781|The Tome of Divinity (7/10)|A|PALADIN||12|1453|Duthorian Rall
1783|The Tome of Divinity (6/8)|A|PALADIN||12|1455|Muiredon Battleforge
1784|The Tome of Divinity (7/8)|A|PALADIN||12|1426|Narm Faulk
1786|The Tome of Divinity (8/10)|A|PALADIN||12|1453|Gazin Tenorm
1787|The Tome of Divinity (9/10)|A|PALADIN||12|1429|Henze Faulk
1795|The Binding (Felhunter)||WARLOCK||30|1413|Strahad Farsan
1796|Components for the Enchanted Gold Bloodrobe (1/5)||WARLOCK||31|1413|Menara Voidrender
1799|Fragments of the Orb of Orahil||WARLOCK||35|1413|Menara Voidrender
1802|Tome of the Cabal (2/3)|A|WARLOCK||30|1455|Krom Stoutarm
1803|Tome of the Cabal (2/3)|H|WARLOCK||30|1458|Jorah Annison
1804|Tome of the Cabal (3/3)|A|WARLOCK||30|1455|Krom Stoutarm
1805|Tome of the Cabal (3/3)|H|WARLOCK||30|1458|Jorah Annison
1821|Agamand Heirlooms|H|WARRIOR||10|1420|Coleman Farthing
1824|Trial at the Field of Giants|H|WARRIOR||20|1413|Ruga Ragetotem
1838|Brutal Armor|H|WARRIOR||20|1413|Thun'grim Firegaze
1842|Satyr Hooves|H|WARRIOR||20|1411|Ula'elek
1844|Chimaeric Horn|H|WARRIOR||20|1456|Orm Stonehoof
1846|Dragonmaw Shinbones|H|WARRIOR||20|1458|Velora Nitely
1858|The Shattered Hand (2/2)|H|ROGUE||10|1454|Therzok
1861|Mirror Lake|A|MAGE||10|1453|Jennea Cannon
1878|Water Pouch Bounty|||r|40|1446|Spigot Operator Luglunket
1880|Mage-tastic Gizmonitor|A|MAGE||10|1455|Bink
1882|The Balnir Farmstead|H|MAGE||10|1458|Anastasia Hartwell
1886|The Deathstalkers (1/4)|H|ROGUE||10|1458|Mennet Carkad
1898|The Deathstalkers (2/4)|H|ROGUE||10|1458|Mennet Carkad
1899|The Deathstalkers (3/4)|H|ROGUE||10|1458|Andron Gant
1918|The Befouled Element|H|||23|1440
1920|Investigate the Blue Recluse|A|MAGE||15|1453|Jennea Cannon
1921|Gathering Materials|A|MAGE||15|1453|Jennea Cannon
1938|Ur's Treatise on Shadow Magic|A|MAGE||26|1453|High Sorcerer Andromath
1940|Pristine Spider Silk|A|MAGE||26|1453|High Sorcerer Andromath
1944|Waters of Xavian|H|MAGE||26|1454|Deino
1945|Laughing Sisters|H|MAGE||26|1454|Deino
1948|Items of Power||MAGE||30|1445|Tabetha
1951|Rituals of Power||MAGE||30|1441|Magus Tirth
1954|The Infernal Orb||MAGE||35|1445|Tabetha
1956|Power in Uldaman||MAGE||35|1445|Tabetha
1960|Investigate the Alchemist Shop|H|MAGE||15|1458|Anastasia Hartwell
1961|Gathering Materials|H|MAGE||15|1458|Anastasia Hartwell
1963|The Shattered Hand (1/2)|H|ROGUE||10|1454|Therzok
1978|The Deathstalkers (4/4)|H|ROGUE||10|1458|Mennet Carkad
1998|Fenwick Thatros|H|ROGUE||16|1458|Mennet Carkad
1999|Tools of the Trade|H|ROGUE||16|1458|Mennet Carkad
2038|Bingles' Missing Supplies|A|||12|1432|Bingles Blastenheimer
2040|Underground Assault|A|||15|1453|Shoni the Shilent
2078|Gyromast's Revenge|A|||14|1439|Gelkak Gyromast
2098|Gyromast's Retrieval|A|||14|1439|Gelkak Gyromast
2118|Plagued Lands|A|||10|1439|Tharnariun Treetender
2159|Dolanaar Delivery|A||||1438|Porthannius
2160|Supplies to Tannok|A||||1426|Hands Springsprocket
2161|A Peon's Burden|H||||1411|Ukor
2178|Easy Strider Living|A|||9|1439|Alanndarian Nightsong
2198|The Shattered Necklace|A|||37
2199|Lore for a Price|A|||37|1455|Talvash del Kissel
2200|Back to Uldaman|A|||37|1455|Talvash del Kissel
2201|Find the Gems|A|||37||Remains of a Paladin
2202|Uldaman Reagent Run|H|||40|1418|Jarkal Mossmeld
2203|Badlands Reagent Run II|H|||40|1418|Jarkal Mossmeld
2204|Restoring the Necklace (1/2)|A|||37
2205|Seek out SI: 7|A|ROGUE||10|1429|Keryn Sylvius
2206|Snatch and Grab|A|ROGUE||10|1453|Master Mathias Shaw
2239|Onin's Report|A|ROGUE||10|1426|Onin MacHammer
2241|The Apple Falls|A|ROGUE||10|1438|Jannok Breezesong
2242|Destiny Calls|A|ROGUE||10|1457|Syurna
2258|Badlands Reagent Run|H|||36|1418|Jarkal Mossmeld
2279|The Platinum Discs (2/3)|A|||40
2280|The Platinum Discs (2/3)|H|||40
2282|Alther's Mill|A|ROGUE||16|1433|Lucius
2283|Necklace Recovery|H|||37|1454|Dran Droffers
2318|Translating the Journal (1/2)|H|||37||Remains of a Paladin
2338|Translating the Journal (2/2)|H|||37|1418|Jarkal Mossmeld
2339|Find the Gems and Power Source|H|||37|1418|Jarkal Mossmeld
2340|Deliver the Gems|H|||37|1418|Jarkal Mossmeld
2342|Reclaimed Treasures|H|||33|1458|Patrick Garrett
2358|Horns of Nez'ra|A|ROGUE||16
2359|Klaven's Tower|A|ROGUE||20|1436|Agent Kearnen
2381|Plundering the Plunderers|H|ROGUE||16|1413|Wrenix the Wretched
2383|Simple Parchment|H|WARRIOR|||1411|Gornek
2418|Power Stones||||30|1418|Rigglefuzz
2438|The Emerald Dreamcatcher|A||||1438|Tallonkai Swiftroot
2439|The Platinum Discs (3/3)|A|||40|1455|High Explorer Magellas
2440|The Platinum Discs (3/3)|H|||40|1456|Sage Truthseeker
2458|Deep Cover|H|ROGUE||20|1454|Shenthul
2459|Ferocitas the Dream Eater|A||||1438|Tallonkai Swiftroot
2478|Mission: Possible But Not Probable|H|ROGUE||20|1413|Taskmaster Fizzule
2479|Hinott's Assistance (1/2)|H|ROGUE||20|1454|Shenthul
2499|Oakenscowl|A|||4|1438|Denalan
2500|Badlands Reagent Run|A|||36|1432|Ghak Healtouch
2501|Badlands Reagent Run II|A|||40|1432|Ghak Healtouch
2518|Tears of the Moon|A|||5|1457|Priestess A'moora
2520|Sathrah's Sacrifice|A|||5|1457|Priestess A'moora
2521|To Serve Kum'isha||||45
2523|Corrupted Songflower|||r|48|1448|Corrupted Songflower
2541|The Sleeping Druid|A|||3|1438|Oben Rageclaw
2561|Druid of the Claw|A|||3||Oben Rageclaw
2581|Snickerfang Jowls||||45|1419|Bloodmage Drazial
2582|Rage of Ages|||r|45|1419|Bloodmage Drazial
2583|A Boar's Vitality||||45|1419|Bloodmage Drazial
2584|Spirit of the Boar|||r|45|1419|Bloodmage Drazial
2585|The Decisive Striker||||45|1419|Bloodmage Drazial
2586|Salt of the Scorpok|||r|45|1419|Bloodmage Drazial
2601|The Basilisk's Bite||||45|1419|Bloodmage Lynnore
2602|Infallible Mind|||r|45|1419|Bloodmage Lynnore
2603|Vulture's Vigor||||45|1419|Bloodmage Lynnore
2604|Spiritual Domination|||r|45|1419|Bloodmage Lynnore
2605|The Thirsty Goblin||||44|1446|Marin Noggenfogger
2606|In Good Taste||||44|1446|Marin Noggenfogger
2609|The Touch of Zanzil (3/3)|A|ROGUE||20|1453|Doc Mixilpixil
2623|The Swamp Talker|H|||45|1435|Bengor
2641|Sprinkle's Secret Ingredient||||44|1446|Sprinkle
2661|Delivery for Marin||||44|1446|Sprinkle
2741|The Super Egg-O-Matic||||42|1446|Egg-O-Matic
2746|Items of Some Consequence|A|||16|1453|Tyrion
2747|An Extraordinary Egg|||r|42|1446|Curgle Cranklehop
2748|A Fine Egg|||r|42|1446|Curgle Cranklehop
2749|An Ordinary Egg|||r|42|1446|Curgle Cranklehop
2750|A Bad Egg|||r|42|1446|Curgle Cranklehop
2751|Barbaric Battlements|H|||32|1454|Orokk Omosh
2752|On Iron Pauldrons|H|||32|1454|Orokk Omosh
2753|Trampled Under Foot|H|||32|1454|Orokk Omosh
2754|Horns of Frenzy|H|||32|1454|Orokk Omosh
2756|The Old Ways|H|||40|1454|Aturk the Anvil
2757|Booty Bay or Bust!|H|||40|1454|Ox
2758|The Origins of Smithing|A|||40|1453|Hank the Hammer
2759|In Search of Galvan|A|||40|1453|Hank the Hammer
2760|The Mithril Order||||40|1434|McGavan
2761|Smelt On, Smelt Off||||40|1434|Galvan the Ancient
2762|The Great Silver Deceiver||||40|1434|Galvan the Ancient
2763|The Art of the Imbue||||40|1434|Galvan the Ancient
2765|Expert Blacksmith!||||40|1434|Galvan the Ancient
2766|Find OOX-22/FE!||||40
2768|Divino-matic Rod||||40|1446|Chief Engineer Bilgewhizzle
2770|Gahz'rilla||||40|1441|Wizzle Brassbolts
2771|A Good Head On Your Shoulders||||40|1446|Trenton Lighthammer
2772|The World At Your Feet||||40|1446|Trenton Lighthammer
2773|The Mithril Kid||||40|1446|Trenton Lighthammer
2781|WANTED: Caliph Scorpidsting||||39|1446
2782|Rin'ji's Secret|H|||42|1425|Rin'ji's Secret
2821|The Mark of Quality|A|||40|1444|Pratt McGrubben
2822|The Mark of Quality|H|||40|1444|Jangdor Swiftstrider
2841|Rig Wars|H|||25|1454|Nogg
2843|Gnomer-gooooone!|H|||20|1434|Scooty
2845|Wandering Shay|A|||44|1444|Shay Leafrunner
2846|Tiara of the Deep||||40|1445|Tabetha
2847|Wild Leather Armor|A|||30|1444|Pratt McGrubben
2848|Wild Leather Shoulders|A|||30|1444|Pratt McGrubben
2849|Wild Leather Vest|A|||30|1444|Pratt McGrubben
2850|Wild Leather Helmet|A|||30|1444|Pratt McGrubben
2851|Wild Leather Boots|A|||30|1444|Pratt McGrubben
2852|Wild Leather Leggings|A|||30|1444|Pratt McGrubben
2853|Master of the Wild Leather|A|||30|1444
2854|Wild Leather Armor|H|||30|1444|Jangdor Swiftstrider
2855|Wild Leather Shoulders|H|||30|1444|Jangdor Swiftstrider
2856|Wild Leather Vest|H|||30|1444|Jangdor Swiftstrider
2857|Wild Leather Helmet|H|||30|1444|Jangdor Swiftstrider
2858|Wild Leather Boots|H|||30|1444|Jangdor Swiftstrider
2859|Wild Leather Leggings|H|||30|1444|Jangdor Swiftstrider
2860|Master of the Wild Leather|H|||30|1444
2862|War on the Woodpaw|H|||39|1444|Hadoken Swiftstrider
2865|Scarab Shells||||40|1446|Tran'rek
2869|Against the Hatecrest (2/2)|A|||40|1444|Latronicus Moonspear
2870|Against Lord Shalzaru|A|||40|1444|Latronicus Moonspear
2871|Delivering the Relic|A|||40|1444|Latronicus Moonspear
2873|Stoley's Shipment||||40|1446|Stoley
2874|Deliver to MacKinley||||40|1446|Stoley
2875|WANTED: Andre Firebeard||||40|1446
2876|Ship Schedules||||40
2878|Corrupted Songflower|||r|48|1448|Corrupted Songflower
2879|The Stave of Equinex|A|||42|1444|Troyas Moonbreeze
2880|Troll Necklace Bounty|A|||40|1425|Fraggar Thundermantle
2881|Troll Necklace Bounty|A||r|40|1425|Fraggar Thundermantle
2882|Cuergo's Gold|||r|40|1446|Inconspicuous Landmark
2903|The Battle Plans|H|||39|1444|Woodpaw Battle Map
2922|Save Techbot's Brain!|A|||20|1455|Tinkmaster Overspark
2924|Essential Artificials|A|||24|1455|Klockmort Spannerspan
2926|Gnogaine|A|||20|1426|Ozzie Togglevolt
2928|Gyrodrillmatic Excavationators|A|||20|1453|Shoni the Shilent
2930|Data Rescue|A|||25|1455|Master Mechanic Castpipe
2932|Grim Message|H|||35|1434|Nimboya
2933|Venom Bottles|H|||40|1425
2934|Undamaged Venom Sac|H|||40|1424|Apothecary Lydon
2937|Summoning Shadra|H|||40|1411|Master Gadrin
2938|Venom to the Undercity|H|||40|1424|Apothecary Lydon
2941|The Borrower|A|||42|1438|Daryn Lightwind
2942|The Morrow Stone|A|||42|1444|Equinex Monolith
2943|Return to Troyas|A|||42|1438|Daryn Lightwind
2944|The Super Snapper FX|A|||42|1446|Curgle Cranklehop
2945|Grime-Encrusted Ring||||24
2946|Seeing What Happens|A|||45|1455|Historian Karnik
2948|Gnome Improvement|A|||28|1455|Talvash del Kissel
2950|Nogg's Ring Redo|H|||28|1454|Nogg
2951|The Sparklematic 5200!||||||The Sparklematic 5200
2952|The Sparklematic 5200!||||||The Sparklematic 5200
2953|More Sparklematic Action|||r|||The Sparklematic 5200
2962|The Only Cure is More Green Glow|A|||20|1426|Ozzie Togglevolt
2966|Seeing What Happens|H|||45|1456|Nara Wildmane
2967|Return to Thunder Bluff|H|||45|1446|Uldum Pedestal
2969|Freedom for All Creatures|A|||38|1444|Kindal Moonweaver
2972|Doling Justice (2/2)|A|||38|1444|Jer'kai Moonweaver
2973|A New Cloak's Sheen|H|||38|1444|Krueg Skullsplitter
2974|A Grim Discovery (1/2)|H|||38|1444|Krueg Skullsplitter
2976|A Grim Discovery (2/2)|H|||37|1444|Krueg Skullsplitter
2977|Return to Ironforge|A|||45|1446|Uldum Pedestal
2978|The Gordunni Scroll|H|||38|1444|Gordunni Scroll
2979|Dark Ceremony|H|||38|1444|Rok Orhan
2987|Gordunni Cobalt|H|||38|1444|Orwin Gizzmick
2990|Thadius Grimshade|A|||40|1425|Gryphon Master Talonaxe
2991|Nekrum's Medallion|A|||40|1419|Thadius Grimshade
2994|Saving Sharpbeak|A|||40|1425|Gryphon Master Talonaxe
3002|The Gordunni Orb|H|||38|1444|Rok Orhan
3022|Handle With Care|A|||42|1446|Curgle Cranklehop
3042|Troll Temper||||40|1446|Trenton Lighthammer
3062|Dark Heart|H|||45|1444|Talo Thornhoof
3065|Simple Tablet|H|WARRIOR|||1411|Gornek
3082|Etched Tablet|H|HUNTER|||1411|Gornek
3083|Encrypted Tablet|H|ROGUE|||1411|Gornek
3084|Rune-Inscribed Tablet|H|SHAMAN|||1411|Gornek
3085|Hallowed Tablet|H|PRIEST|||1411|Gornek
3086|Glyphic Tablet|H|MAGE|||1411|Gornek
3087|Etched Parchment|H|HUNTER|||1411|Gornek
3088|Encrypted Parchment|H|ROGUE|||1411|Gornek
3089|Rune-Inscribed Parchment|H|SHAMAN|||1411|Gornek
3090|Tainted Parchment|H|WARLOCK||||Gornek
3091|Simple Note|H|WARRIOR||||Grull Hawkwind
3092|Etched Note|H|HUNTER|||1412|Grull Hawkwind
3093|Rune-Inscribed Note|H|SHAMAN||||Grull Hawkwind
3094|Verdant Note|H|DRUID|||1412|Grull Hawkwind
3095|Simple Scroll|H|WARRIOR|||1420|Shadow Priest Sarvis
3096|Encrypted Scroll|H|ROGUE|||1420|Shadow Priest Sarvis
3097|Hallowed Scroll|H|PRIEST|||1420|Shadow Priest Sarvis
3098|Glyphic Scroll|H|MAGE|||1420|Shadow Priest Sarvis
3099|Tainted Scroll|H|WARLOCK|||1420|Shadow Priest Sarvis
3100|Simple Letter|A|WARRIOR|||1429|Marshal McBride
3101|Consecrated Letter|A|PALADIN|||1429|Marshal McBride
3102|Encrypted Letter|A|ROGUE|||1429|Marshal McBride
3103|Hallowed Letter|A|PRIEST|||1429|Marshal McBride
3104|Glyphic Letter|A|MAGE|||1429|Marshal McBride
3105|Tainted Letter|A|WARLOCK|||1429|Marshal McBride
3106|Simple Rune|A|WARRIOR|||1426|Sten Stoutarm
3107|Consecrated Rune|A|PALADIN|||1426|Sten Stoutarm
3108|Etched Rune|A|HUNTER|||1426|Sten Stoutarm
3109|Encrypted Rune|A|ROGUE|||1426|Sten Stoutarm
3110|Hallowed Rune|A|PRIEST|||1426|Sten Stoutarm
3111|Glyphic Rune|A|||1
3112|Simple Memorandum|A|WARRIOR|||1426|Sten Stoutarm
3113|Encrypted Memorandum|A|ROGUE|||1426|Sten Stoutarm
3114|Glyphic Memorandum|A|MAGE|||1426|Sten Stoutarm
3115|Tainted Memorandum|A|WARLOCK|||1426|Sten Stoutarm
3116|Simple Sigil|A|WARRIOR|||1438|Conservator Ilthalaine
3117|Etched Sigil|A|HUNTER|||1438|Conservator Ilthalaine
3118|Encrypted Sigil|A|ROGUE|||1438|Conservator Ilthalaine
3119|Hallowed Sigil|A|PRIEST|||1438|Conservator Ilthalaine
3120|Verdant Sigil|A|DRUID|||1438|Conservator Ilthalaine
3121|A Strange Request|H|||40|1444|Witch Doctor Uzer'i
3122|Return to Witch Doctor Uzer'i|H|||40|1454|Neeru Fireblade
3123|Testing the Vessel|H|||40|1444|Witch Doctor Uzer'i
3124|Hippogryph Muisek|H|||40|1444|Witch Doctor Uzer'i
3125|Faerie Dragon Muisek|H|||40|1444|Witch Doctor Uzer'i
3126|Treant Muisek|H|||40|1444|Witch Doctor Uzer'i
3127|Mountain Giant Muisek|H|||40|1444|Witch Doctor Uzer'i
3128|Natural Materials|H|||40|1444|Witch Doctor Uzer'i
3161|Gahz'ridian||||43|1446|Marvon Rivetseeker
3181|The Horn of the Beast|A|||40|1427
3182|Proof of Deed|A|||40|1432|Mountaineer Pebblebitty
3201|At Last!|A|||40|1455|Curator Thorius
3281|Stolen Silver|H|||9|1413|Gazrog
3341|Bring the End|H|||37|1458|Andrew Brownell
3361|A Refugee's Quandary|A|||3|1426|Felix Whindlebolt
3363|Corrupted Songflower|||r|48|1448|Corrupted Songflower
3364|Scalding Mornbrew Delivery|A|||4|1426|Nori Pridedrift
3365|Bring Back the Mug|A|||4|1426|Durnan Furcutter
3368|Suntara Stones (2/2)|A|||40|1427|Singed Letter
3369|In Nightmares|H|||15|1413|Falla Sagewind
3370|In Nightmares|A|||15|1413|Falla Sagewind
3372|Release Them|A|||40|1427|Dying Archaeologist
3374|The Essence of Eranikus||||48|1435|Itharius
3375|Replacement Phial|A||r|37|1455|Talvash del Kissel
3376|Break Sharptusk!|H|||3|1412|Brave Windfeather
3378|Prayer to Elune (2/2)|A|||40|1427|Zamael Lunthistle
3381|A Meeting with the Master||||45
3385|The Undermarket (1/2)||||40|1427|Nilith Lokrav
3442|The Flawless Flame||||40|1427|Kalaran Windblade
3443|Forging the Shaft||||40|1427|Kalaran Windblade
3444|The Stone Circle||||46|1446|Marvon Rivetseeker
3446|Into the Depths||||46|1446|Marvon Rivetseeker
3449|Arcane Runes|A|||45|1455|Tymor
3452|The Flame's Casing||||40|1427|Kalaran Windblade
3454|The Torch of Retribution (2/2)||||40|1427|Velarok Windblade
3461|Return to Tymor|A|||45|1447|Pilot Xiggs Fuselighter
3463|Set Them Ablaze!||||40|1427|Squire Maltrake
3481|Trinkets...||||40|1427|Hoard of the Black Dragonflight
3501|Everything Counts In Large Amounts||||45|1419|Kum'isha the Collector
3502|One Draenei's Junk...|||r|45|1419|Kum'isha the Collector
3506|Betrayed||||44
3510|The Name of the Beast (2/3)||||45|1447|Lord Arkkoroc
3511|The Name of the Beast (3/3)||||45|1447|Lord Arkkoroc
3513|The Runed Scroll|H|||15
3514|Horde Presence|H|||15|1413|Kadrak
3517|Stealing Knowledge|H|||45|1447|Jediga
3518|Delivery to Magatha|H|||45|1447|Jediga
3520|Screecher Spirits||||40|1446|Yeh'kinya
3521|Iverron's Antidote (1/2)|A|||2|1438|Dirania Silvershine
3522|Iverron's Antidote (2/2)|A|||2|1438|Dirania Silvershine
3523|Scourge of the Downs||||32||Belnistrasz
3524|Washed Ashore (1/2)|A|||11|1439|Gwennyth Bly'Leggonde
3526|Goblin Engineering|H|||30|1458|Graham Van Talen
3527|The Prophecy of Mosh'aru||||40|1446|Yeh'kinya
3528|The God Hakkar||||40|1446|Yeh'kinya
3541|Delivery to Jes'rimon|H|||45|1447|Jediga
3542|Delivery to Andron Gant|H|||45|1447|Jediga
3561|Delivery to Archmage Xylem|H|||45|1447|Jediga
3562|Magatha's Payment to Jediga|H|||45|1456|Magatha Grimtotem
3563|Jes'rimon's Payment to Jediga|H|||45|1454|Jes'rimon
3564|Andron's Payment to Jediga|H|||45|1458|Andron Gant
3565|Xylem's Payment to Jediga|H|||45|1447|Archmage Xylem
3566|Rise, Obsidion!|A|||40|1427|Dying Archaeologist
3568|Seeping Corruption (1/3)|H|||45|1458|Chemist Cuely
3569|Seeping Corruption (2/3)|H|||45|1458|Chemist Cuely
3601|Kim'jael Indeed!||||47|1447|Kim'jael
3602|Azsharite||||45|1447|Loramus Thalipedes
3621|The Formation of Felbane||||45|1447|Loramus Thalipedes
3627|Uniting the Shattered Amulet||||45|1435|Fallen Hero of the Horde
3628|You Are Rakh'likh, Demon||||45|1435|Fallen Hero of the Horde
3629|Goblin Engineering|A|||30|1453|Lilliam Sparkspindle
3630|Gnome Engineering|A|||30|1453|Lilliam Sparkspindle
3632|Gnome Engineering|A|||30|1455|Springspindle Fizzlegear
3633|Goblin Engineering|H|||30|1413|Tinkerwiz
3634|Gnome Engineering|A|||30|1413|Tinkerwiz
3635|Gnome Engineering|H|||30|1458|Graham Van Talen
3637|Gnome Engineering|H|||30|1413|Tinkerwiz
3638|The Pledge of Secrecy||||30|1446|Nixx Sprocketspring
3639|Show Your Work||||30|1446|Nixx Sprocketspring
3640|The Pledge of Secrecy|A|||30|1455|Tinkmaster Overspark
3641|Show Your Work|A|||30|1455|Tinkmaster Overspark
3642|The Pledge of Secrecy|H|||30|1434|Oglethorpe Obnoticus
3643|Show Your Work|H|||30|1434|Oglethorpe Obnoticus
3644|Membership Card Renewal|||r|30|1446|Nixx Sprocketspring
3645|Membership Card Renewal|H||r|30|1434|Oglethorpe Obnoticus
3646|Membership Card Renewal|||r|30|1413|Vazario Linkgrease
3647|Membership Card Renewal|A||r|30|1455|Tinkmaster Overspark
3661|Favored of Elune?|A|||42|1438|Erelas Ambersky
3741|Hilary's Necklace||||12|1433|Shawn
3761|Un'Goro Soil|H|||47|1456|Arch Druid Hamuul Runetotem
3764|Un'Goro Soil|A|||47|1457|Arch Druid Fandral Staghelm
3781|Morrowgrain Research (1/2)|A|||47|1457|Arch Druid Fandral Staghelm
3782|Morrowgrain Research (1/2)|H|||47|1456|Arch Druid Hamuul Runetotem
3783|Are We There, Yeti? (1/3)||||52|1452|Umi Rumplesnicker
3785|Morrowgrain Research (2/2)|A|||47|1457|Mathrengyl Bearwalker
3786|Morrowgrain Research (2/2)|H|||47|1456|Bashana Runetotem
3791|The Mystery of Morrowgrain|A|||47|1444|Quintis Jonespyre
3792|Morrowgrain to Feathermoon Stronghold|A||r|47|1444|Quintis Jonespyre
3802|Dark Iron Legacy (2/2)||||48||Franclorn Forgewright
3803|Morrowgrain to Darnassus|A||r|47|1457|Mathrengyl Bearwalker
3804|Morrowgrain to Thunder Bluff|H||r|47|1456|Bashana Runetotem
3822|Krom'Grul|H|||48|1428|Sha'ni Proudtusk
3824|Gor'tesh the Brute Lord|A|||48|1428|Oralius
3825|Ogre Head On A Stick = Party|A|||48|1428|Oralius
3841|An Orphan Looking For a Home|A|||38|1444|Kindal Moonweaver
3842|A Short Incubation|A|||38|1441|Quentin
3843|The Newest Member of the Family|A|||38|1441|Quentin
3845|It's a Secret to Everybody (2/3)||||47|1449|A Small Pack
3861|CLUCK!|A||r|||Chicken
3881|Expedition Salvation||||48|1449|Williden Marshal
3882|Roll the Bones||||49|1449|Spark Nilminer
3883|Alien Ecology||||48|1449|Hol'anyee Marshal
3884|Williden's Journal||||48
3902|Scavenging Deathknell|H|||2|1420|Deathguard Saltain
3904|Milly's Harvest|A|||2|1429|Milly Osworth
3905|Grape Manifest|A|||2|1429|Milly Osworth
3907|Disharmony of Fire|H|||48|1418|Thunderheart
3908|It's a Secret to Everybody (3/3)||||47|1449|Linken
3909|The Videre Elixir||||47|1452|Donova Snowden
3911|The Last Element
3912|Meet at the Grave||||47|1452|Donova Snowden
3913|A Grave Situation||||47|1446|Gaeriyan
3914|Linken's Sword||||47|1446|A Conspicuous Gravestone
3921|Wenikee Boltbucket|H|||10|1413|Sputtervalve
3922|Nugget Slugs|H|||10|1413|Wenikee Boltbucket
3923|Rilli Greasygob|H|||10|1413|Wenikee Boltbucket
3924|Samophlange Manual|H|||10|1454|Rilli Greasygob
3961|Linken's Adventure||||47|1449|J.D. Collie
3962|It's Dangerous to Go Alone||||47|1449|Linken
4005|Aquementas||||47|1448|Eridan Bluewind
4021|Counterattack!|H|||11|1413|Regthar Deathgate
4022|A Taste of Flame (1/2)||||52|1428|Cyrus Therepentous
4023|A Taste of Flame (1/2) (B)||||52|1428|Cyrus Therepentous
4024|A Taste of Flame (2/2)|||||1428|Cyrus Therepentous
4041|The Videre Elixir|||r||1444|Gregan Brewspewer
4061|The Rise of the Machines (1/3)|H|||52|1418|Hierophant Theodora Mulvadania
4062|The Rise of the Machines (2/3)|H|||52|1418|Hierophant Theodora Mulvadania
4063|The Rise of the Machines (3/3)|H|||52|1418|Lotwil Veriatus
4083|The Spectral Chalice||||40||Spectral Chalice
4084|Silver Heart||||47|1448|Eridan Bluewind
4101|Cleansing Felwood|A|||48|1448|Arathandris Silversky
4102|Cleansing Felwood|H|||48|1448|Maybess Riverbreeze
4103|Salve via Hunting (2/2)|A||r|48|1448|Arathandris Silversky
4104|Salve via Mining (2/2)|A||r|48|1448|Arathandris Silversky
4105|Salve via Gathering (2/2)|A||r|48|1448|Arathandris Silversky
4106|Salve via Skinning (2/2)|A||r|48|1448|Arathandris Silversky
4107|Salve via Disenchanting (2/2)|A||r|48|1448|Arathandris Silversky
4108|Salve via Hunting (2/2)|H||r|48|1448|Maybess Riverbreeze
4109|Salve via Mining (2/2)|H||r|48|1448|Maybess Riverbreeze
4110|Salve via Gathering (2/2)|H||r|48|1448|Maybess Riverbreeze
4111|Salve via Skinning (2/2)|H||r|48|1448|Maybess Riverbreeze
4112|Salve via Disenchanting (2/2)|H||r|48|1448|Maybess Riverbreeze
4113|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4114|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4115|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4116|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4117|Corrupted Whipper Root|||r|48|1448|Corrupted Whipper Root
4118|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4119|Corrupted Night Dragon|||r|48|1448|Corrupted Night Dragon
4121|Precarious Predicament|H|||52|1428|Grark Lorkrub
4122|Grark Lorkrub|H|||52|1418|Lexlort
4123|The Heart of the Mountain||||50|1428|Maxwort Uberglint
4126|Hurley Blackbreath|A|||50|1426|Ragnar Thunderbrew
4127|Boat Wreckage|A|||40|1444|Wrecked Row Boat
4129|The Knife Revealed|A|||40|1444|Ginro Hearthkindle
4134|Lost Thunderbrew Recipe|H|||50|1418|Shadowmage Vivian Lagrave
4135|The Writhing Deep|A|||40|1444|Large Leather Backpacks
4136|Ribbly Screwspigot||||48|1428|Yuka Screwspigot
4141|Muigin and Larion|A|||47|1449|Muigin
4142|A Visit to Gregan|A|||47|1449|Muigin
4143|Haze of Evil|A|||47|1444|Gregan Brewspewer
4144|Bloodpetal Sprouts|A|||47|1449|Muigin
4146|Zapper Fuel|H|||47|1413|Liv Rizzlefix
4148|Bloodpetal Zapper|H|||47|1449|Larion
4161|Recipe of the Kaldorei|A||||1438|Zarrin
4181|Goblin Engineering|A|||30|1455|Springspindle Fizzlegear
4183|The True Masters (1/6)|A|||48|1428|Helendis Riverhorn
4184|The True Masters (2/6)|A|||48|1433|Magistrate Solomon
4186|The True Masters (4/6)|A|||48|1453|Highlord Bolvar Fordragon
4201|The Love Potion||||50||Mistress Nagmara
4221|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4222|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4244|Chasing A-Me 01 (2/3)||||48|1449|A-Me 01
4261|Ancient Spirit|A|||49|1448|Arei
4264|A Crumpled Up Note|A|||50
4267|Rise of the Silithid|A|||40|1444|Shandris Feathermoon
4281|Thalanaar Delivery|A|||40|1444
4282|A Shred of Hope|A|||50||Marshal Windsor
4283|FIFTY! YEP!|A|||50|1428|Oralius
4284|Crystals of Power||||47|1449|J.D. Collie
4286|The Good Stuff|A|||50|1428|Oralius
4289|The Apes of Un'Goro||||47|1449|Torwa Pathfinder
4290|The Fare of Lar'korwi||||48|1449|Torwa Pathfinder
4291|The Scent of Lar'korwi||||48|1449|Torwa Pathfinder
4292|The Bait for Lar'korwi||||48|1449|Torwa Pathfinder
4293|A Sample of Slime...|H|||48|1458|Chemist Fuely
4294|... and a Batch of Ooze|H|||48|1458|Chemist Fuely
4295|Rocknot's Ale|||r|||Private Rocknot
4296|Tablet of the Seven||||50|1428|Maxwort Uberglint
4297|Food for Baby|A|||38|1425|Agnar Beastamer
4300|Bone-Bladed Weapons|H|||48|1454|Jes'rimon
4301|The Mighty U'cha||||50|1449|Torwa Pathfinder
4321|Making Sense of It||||47|1449|J.D. Collie
4343|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4381|Crystal Restore|||r|47|1449|Northern Crystal Pylon
4382|Crystal Force|||r|47|1449|Eastern Crystal Pylon
4383|Crystal Ward|||r|47|1449|Western Crystal Pylon
4384|Crystal Yield|||r|47|1449|Western Crystal Pylon
4385|Crystal Charge|||r|47|1449|Northern Crystal Pylon
4386|Crystal Spire|||r|47|1449|Eastern Crystal Pylon
4401|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4402|Galgar's Cactus Apple Surprise|H||||1411|Galgar
4403|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4441|Felbound Ancients|A|||49|1448|Eridan Bluewind
4443|Corrupted Whipper Root|||r|48|1448|Corrupted Whipper Root
4444|Corrupted Whipper Root|||r|48|1448|Corrupted Whipper Root
4445|Corrupted Whipper Root|||r|48|1448|Corrupted Whipper Root
4446|Corrupted Whipper Root|||r|48|1448|Corrupted Whipper Root
4447|Corrupted Night Dragon|||r|48|1448|Corrupted Night Dragon
4448|Corrupted Night Dragon|||r|48|1448|Corrupted Night Dragon
4449|Caught!||||43|1427|Wooden Outhouse
4450|Ledger from Tanaris||||43|1427|Wooden Outhouse
4451|The Key to Freedom||||43|1427|Wooden Outhouse
4461|Corrupted Whipper Root|||r|48|1448|Corrupted Whipper Root
4462|Corrupted Night Dragon|||r|48|1448|Corrupted Night Dragon
4463|Libram of Rumination|||r|50|1428|Mathredis Firestar
4464|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4465|Corrupted Songflower|||r|48|1448|Corrupted Songflower
4466|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4467|Corrupted Windblossom|||r|48|1448|Corrupted Windblossom
4481|Libram of Constitution|||r|50|1428|Mathredis Firestar
4482|Libram of Tenacity|||r|50|1428|Mathredis Firestar
4483|Libram of Resilience|||r|50|1428|Mathredis Firestar
4484|Libram of Voracity|||r|50|1428|Mathredis Firestar
4492|Lost!||||50|1449|Spraggle Frock
4496|Bungle in the Jungle||||50|1446|Alchemist Pestlezugg
4502|Volcanic Activity||||49|1413|Liv Rizzlefix
4503|Shizzle's Flyer||||49|1449|Shizzle
4504|Super Sticky||||48|1446|Tran'rek
4505|Well of Corruption|H|||49|1448|Winna Hazzard
4506|Corrupted Sabers|H|||49|1448|Winna Hazzard
4507|Pawn Captures Queen||||50|1446|Alchemist Pestlezugg
4508|Calm Before the Storm (1/2)|A|||50|1446
4509|Calm Before the Storm (1/2)|H|||50|1446
4510|Calm Before the Storm (2/2)|A|||50|1457|Gracina Spiritmight
4512|A Little Slime Goes a Long Way (1/2)|A|||48|1455|Laris Geardawdle
4513|A Little Slime Goes a Long Way (2/2)|A|||40|1455|Laris Geardawdle
4542|Message to Freewind Post|H|||23|1441|Brave Moonhorn
4561|Testing for Impurities - Un'Goro Crater|H||r|48|1458|Testing Equipment
4581|Kayneth Stillwind|A|||24|1440|Shindrell Swiftfire
4601|The Sparklematic 5200!||||||The Sparklematic 5200
4602|The Sparklematic 5200!||||||The Sparklematic 5200
4603|More Sparklematic Action|||r|||The Sparklematic 5200
4604|More Sparklematic Action|||r|||The Sparklematic 5200
4605|The Sparklematic 5200!||||||The Sparklematic 5200
4606|The Sparklematic 5200!||||||The Sparklematic 5200
4642|Melding of Influences|H|||48|1458|Chemist Fuely
4661|Testing for Corruption - Felwood|H||r|48|1458|Testing Equipment
4681|Washed Ashore (2/2)|A|||11|1439|Gwennyth Bly'Leggonde
4722|Beached Sea Turtle (1/5)|A|||11|1439|Beached Sea Turtle
4723|Beached Sea Creature (1/4)|A|||11|1439|Beached Sea Creature
4725|Beached Sea Turtle (2/5)|A|||12|1439|Beached Sea Turtle
4726|Broodling Essence||||50|1428|Tinkee Steamboil
4727|Beached Sea Turtle (3/5)|A|||12|1439|Beached Sea Turtle
4728|Beached Sea Creature (2/4)|A|||12|1439|Beached Sea Creature
4729|Kibler's Exotic Pets||||55|1428|Kibler
4730|Beached Sea Creature (3/4)|A|||12|1439|Beached Sea Creature
4731|Beached Sea Turtle (4/5)|A|||13|1439|Beached Sea Turtle
4732|Beached Sea Turtle (5/5)|A|||13|1439|Beached Sea Turtle
4733|Beached Sea Creature (4/4)|A|||13|1439|Beached Sea Creature
4734|Egg Freezing||||57|1428|Tinkee Steamboil
4735|Egg Collection||||57|1428|Tinkee Steamboil
4742|Seal of Ascension (1/2)||||57||Scarshield Infiltrator
4743|Seal of Ascension (2/2)||||57||Scarshield Infiltrator
4762|The Cliffspring River|A|||11|1439|Thundris Windweaver
4763|The Blackwood Corrupted|A|||15|1439|Thundris Windweaver
4764|Doomrigger's Clasp|A|||57|1428|Mayara Brightwing
4765|Delivery to Ridgewell|A|||57|1428|Mayara Brightwing
4767|Wind Rider|H|||25|1441|Elu
4768|The Darkstone Tablet|H|||57|1418|Shadowmage Vivian Lagrave
4771|Dawn's Gambit||||57|1423|Betina Bigglezink
4781|Components for the Enchanted Gold Bloodrobe (2/5)||WARLOCK||31|1413|Menara Voidrender
4783|Components for the Enchanted Gold Bloodrobe (4/5)||WARLOCK||31|1413|Menara Voidrender
4784|Components for the Enchanted Gold Bloodrobe (5/5)||WARLOCK||31|1413|Menara Voidrender
4785|Fine Gold Thread||WARLOCK|r|31|1434|Xizk Goodstitch
4787|The Ancient Egg||||40|1446|Yeh'kinya
4788|The Final Tablets||||40|1446|Prospector Ironboot
4801|Frostsaber E'ko|||r|55|1452|Witch Doctor Mau'ari
4802|Winterfall E'ko|||r|55|1452|Witch Doctor Mau'ari
4803|Shardtooth E'ko|||r|55|1452|Witch Doctor Mau'ari
4804|Chillwind E'ko|||r|55|1452|Witch Doctor Mau'ari
4805|Ice Thistle E'ko|||r|55|1452|Witch Doctor Mau'ari
4806|Frostmaul E'ko|||r|55|1452|Witch Doctor Mau'ari
4807|Wildkin E'ko|||r|55|1452|Witch Doctor Mau'ari
4808|Felnok Steelspring||||50|1428|Tinkee Steamboil
4809|Chillwind Horns||||50|1452|Felnok Steelspring
4810|Return to Tinkee||||50|1452|Felnok Steelspring
4812|As Water Cascades|A|||12|1439|Sentinel Glynda Nal'Shea
4821|Alien Egg|H|||24|1441|Hagar Lightninghoof
4862|En-Ay-Es-Tee-Why||||55|1428|Kibler
4864|Enraged Wildkin (4/4)|A|||53|1452|Jaron's Wagon
4867|Urok Doomhowl||||55||Warosh
4881|Assassination Plot|H|||23|1441
4882|Guarding Secrets (1/2)|H|||52
4883|Guarding Secrets (2/2)|H|||52|1448|Trull Failbane
4903|Warlord's Command|H|||55|1418|Warlord Goretooth
4962|Shard of a Felhound||WARLOCK||35|1413|Acolyte Wytula
4963|Shard of an Infernal||WARLOCK||35|1413|Acolyte Magaz
4970|Frostsaber Provisions|A||r|58|1452|Rivern Frostwind
4971|A Matter of Time||||53|1422|Chromie
4972|Counting Out Time (1/2)||||53|1422|Chromie
4973|Counting Out Time (2/2)|||r|53|1422|Chromie
4974|For The Horde!|H|||55|1454|Thrall
4976|Returning the Cleansed Orb||WARLOCK||35|1445|Tabetha
4982|Bijou's Belongings|H|||55
4983|Bijou's Reconnaissance Report|H|||55||Bijou
4986|Glyphed Oaken Branch|A|||51|1422
4987|Glyphed Oaken Branch|H|||51|1422
5001|Bijou's Belongings|A|||55
5002|Message to Maxwell|A|||55||Bijou
5022|Better Late Than Never (2/2)|A|||50|1422
5023|Better Late Than Never (2/2)|H|||50|1422
5041|Supplies for the Crossroads|H|||9|1413|Thork
5042|Agamaggan's Strength|H||r|14|1413|Mangletooth
5043|Agamaggan's Agility|H||r|14|1413|Mangletooth
5044|Wisdom of Agamaggan|H||r|14|1413|Mangletooth
5045|Rising Spirit|H||r|14|1413|Mangletooth
5046|Razorhide|H||r|14|1413|Mangletooth
5047|Pip Quickwit, At Your Service!||||57||Pip Quickwit
5048|Good Natured Emma|A|||50|1453|Royal Factor Bathrilor
5049|The Jeremiah Blues|H|||50|1458|Royal Overseer Bauhaus
5051|Two Halves Become One||||50|1422|Janice Felstone
5052|Blood Shards of Agamaggan|H|||14|1413|Mangletooth
5056|Shy-Rotam|H|||53|1452|Storm Shadowhoof
5059|Locked Away|||r|52|1422|Outhouse
5060|Locked Away||||52|1422|Locked Cabinet
5062|Sacred Fire|H|||24|1441|Motega Firemane
5063|Cap of the Scarlet Savant|||r|57|1452|Malyfous Darkhammer
5064|Grimtotem Spying|H|||24|1441|Cliffwatcher Longhorn
5065|The Lost Tablets of Mosh'aru||||40|1446|Prospector Ironboot
5067|Leggings of Arcana|||r|57|1452|Malyfous Darkhammer
5068|Breastplate of Bloodthirst|||r|57|1452|Malyfous Darkhammer
5083|Winterfall Firewater||||52
5085|Mystery Goo||||52|1448|Deadwood Cauldron
5086|Toxic Horrors||||52|1452|Donova Snowden
5087|Winterfall Runners||||52|1452|Donova Snowden
5088|Arikara|H|||24|1456|Magatha Grimtotem
5089|General Drakkisath's Command|A|||55
5096|Scarlet Diversions|H|||50|1420|High Executor Derrington
5097|All Along the Watchtowers|A|||50|1422|Commander Ashlam Valorfist
5098|All Along the Watchtowers|H|||50|1420|High Executor Derrington
5103|Hot Fiery Death||||55||Human Remains
5122|The Medallion of Faith|||r|||Aurius
5123|The Final Piece||||52|1452
5124|Fiery Plate Gauntlets||||55|1452|Malyfous Darkhammer
5125|Aurius' Reckoning||||||Aurius
5126|Lorax's Tale||||55|1452|Lorax
5127|The Demon Forge||||55|1452|Lorax
5128|Words of the High Chief||||52|1452|Donova Snowden
5141|Dragonscale Leatherworking|A||||1447|Peter Galen
5143|Tribal Leatherworking|A||||1444|Caryssia Moonhunter
5144|Elemental Leatherworking|A||||1427|Sarah Tanner
5145|Dragonscale Leatherworking|H||||1418|Thorkaf Dragoneye
5146|Elemental Leatherworking|H||||1417|Brumn Winterhoof
5147|Wanted - Arnak Grimtotem|H|||25|1441|Wanted Poster - Arnak Grimtotem
5148|Tribal Leatherworking|H||||1434|Se'Jib
5149|Pamela's Doll||||50|1423|Pamela Redpath
5150|Dadanga is Hungry!|||r|47|1449|Dadanga
5151|Hypercapacitor Gizmo|H|||24|1441|Wizlo Bearingshiner
5153|A Strange Historian||||50|1422|Marlene Redpath
5154|The Annals of Darrowshire||||50|1422|Chromie
5157|Collection of the Corrupt Water||||48|1448|Greta Mosshoof
5158|Seeking Spiritual Aid||||48|1448|Greta Mosshoof
5159|Cleansed Water Returns to Felwood||||48|1413|Islen Waterseer
5160|The Matron Protectorate||||57||Awbee
5163|Are We There, Yeti? (3/3)||||52|1452|Umi Rumplesnicker
5165|Dousing the Flames of Protection||||48|1448|Greta Mosshoof
5166|Breastplate of the Chromatic Flight||||57|1422|Catalogue of the Wayward
5167|Legplates of the Chromatic Defier||||57|1422|Catalogue of the Wayward
5168|Heroes of Darrowshire||||50|1423|Carlin Redpath
5181|Villains of Darrowshire||||50|1423|Carlin Redpath
5202|A Strange Red Key||||49
5206|Marauders of Darrowshire||||50|1423|Carlin Redpath
5210|Brother Carlin||||50|1422|Chromie
5212|The Flesh Does Not Lie||||55|1423|Betina Bigglezink
5213|The Active Agent||||55|1423|Betina Bigglezink
5214|The Great Ezra Grimm||||55|1423|Smokey LaRue
5216|Target: Felstone Field|A|||50|1422|High Priestess MacDonnell
5217|Return to Chillwind Camp|A|||50|1422
5218|Felstone Field Cauldron|||r|50|1422|Scourge Cauldron
5219|Target: Dalson's Tears|A|||50|1422|High Priestess MacDonnell
5220|Return to Chillwind Camp|A|||50|1422
5221|Dalson's Tears Cauldron|||r|50|1422|Scourge Cauldron
5222|Target: Writhing Haunt|A|||50|1422|High Priestess MacDonnell
5223|Return to Chillwind Camp|A|||50|1422
5224|Writhing Haunt Cauldron|||r|50|1422|Scourge Cauldron
5225|Target: Gahrron's Withering|A|||50|1422|High Priestess MacDonnell
5226|Return to Chillwind Camp|A|||50|1422
5227|Gahrron's Withering Cauldron|||r|50|1422|Scourge Cauldron
5229|Target: Felstone Field|H|||50|1420|Shadow Priestess Vandis
5230|Return to the Bulwark|H|||50|1422
5231|Target: Dalson's Tears|H|||50|1420|Shadow Priestess Vandis
5232|Return to the Bulwark|H|||50|1422
5233|Target: Writhing Haunt|H|||50|1420|Shadow Priestess Vandis
5234|Return to the Bulwark|H|||50|1422
5235|Target: Gahrron's Withering|H|||50|1420|Shadow Priestess Vandis
5236|Return to the Bulwark|H|||50|1422
5242|A Final Blow||||48|1448|Greta Mosshoof
5243|Houses of the Holy||||55|1423|Leonid Barthalomew the Revered
5245|Troubled Spirits of Kel'Theril|A|||49|1452|Jaron Stoneshaper
5246|Fragments of the Past (1/2)|A|||53|1423|Aurora Skycaller
5247|Fragments of the Past (2/2)|A|||53|1423|Aurora Skycaller
5248|Tormented By the Past|A|||53|1423|Aurora Skycaller
5252|Remorseful Highborne|A|||53|1452|Remorseful Highborne
5253|The Crystal of Zin-Malor|A|||53|1452|Wynd Nightchaser
5262|The Truth Comes Crashing Down||||55
5263|Above and Beyond||||55|1423|Duke Nicholas Zverenhoff
5282|The Restless Souls (2/2)||||55|1423|Egan
5283|The Art of the Armorsmith|A||||1455|Grumnus Steelshaper
5284|The Way of the Weaponsmith|A||||1455|Ironus Coldsteel
5301|The Art of the Armorsmith|H||||1454|Okothos Ironrager
5302|The Way of the Weaponsmith|H||||1454|Borgosh Corebender
5305|Sweet Serenity||||50|1452|Lilith the Lithe
5306|Snakestone of the Shadow Huntress||||50|1452|Kilram
5307|Corruption||||50|1452|Seril Scourgebane
5321|The Sleeper Has Awakened|A|||17|1439|Kerlonian Evershade
5341|Barov Family Fortune|H|||52|1420|Alexi Barov
5342|The Last Barov|H|||52|1420|Alexi Barov
5343|Barov Family Fortune|A|||52|1422|Weldon Barov
5344|The Last Barov|A|||52|1422|Weldon Barov
5361|Family Tree|H|||32|1441|Cliffwatcher Longhorn
5381|Hand of Iruxos|H|||32|1443|Taiga Wisemane
5385|The Remains of Trey Lightforge||||49|1448|Remains of Trey Lightforge
5386|Catch of the Day|H|||32|1443|Nataka Longhorn
5402|Minion's Scourgestones|A||r|50|1422|Argent Officer Pureheart
5403|Invader's Scourgestones|A||r|50|1422|Argent Officer Pureheart
5404|Corruptor's Scourgestones|A||r|50|1422|Argent Officer Pureheart
5406|Corruptor's Scourgestones|H||r|50|1420|Argent Officer Garush
5407|Invader's Scourgestones|H||r|50|1420|Argent Officer Garush
5408|Minion's Scourgestones|H||r|50|1420|Argent Officer Garush
5421|Fish in a Bucket|H||r|25|1443|Jinar'Zillen
5441|Lazy Peons|H|||3|1411|Foreman Thazz'ril
5461|The Human, Ras Frostwhisper||||57|1422|Magistrate Marduke
5462|The Dying, Ras Frostwhisper||||57|1422|Magistrate Marduke
5463|Menethil's Gift (1/2)||||57|1423|Leonid Barthalomew the Revered
5464|Menethil's Gift (2/2)||||57||Menethil's Gift
5465|Soulbound Keepsake||||57|1423|Leonid Barthalomew the Revered
5466|The Lich, Ras Frostwhisper||||57|1422|Magistrate Marduke
5481|Gordo's Task|H|||5|1420|Gordo
5482|Doom Weed|H|||5|1420|Junior Apothecary Holland
5501|Bone Collector||||33|1443|Bibbly F'utzbuckle
5502|A Warden of the Horde|H||y|10|1454|Orcish Orphan
5504|Mantles of the Dawn|H|||55|1420|Argent Quartermaster Hasana
5507|Mantles of the Dawn|A|||55|1422|Argent Quartermaster Lightspark
5508|Corruptor's Scourgestones|||r|50|1423|Duke Nicholas Zverenhoff
5509|Invader's Scourgestones|||r|50|1423|Duke Nicholas Zverenhoff
5510|Minion's Scourgestones|||r|50|1423|Duke Nicholas Zverenhoff
5513|Mantles of the Dawn||||55|1423|Quartermaster Miranda Breechlock
5514|Mold Rhymes With...|H|||55|1420|Apothecary Dithers
5515|Krastinov's Bag of Horrors||||55|1422|Eva Sarkhoff
5517|Chromatic Mantle of the Dawn||||55|1423|Quartermaster Miranda Breechlock
5518|The Gordok Ogre Suit||||56||Knot Thimblejack
5519|The Gordok Ogre Suit|||r|56||Knot Thimblejack
5521|Chromatic Mantle of the Dawn|A|||55|1422|Argent Quartermaster Lightspark
5522|Leonid Barthalomew||||57|1428|Tinkee Steamboil
5524|Chromatic Mantle of the Dawn|H|||55|1420|Argent Quartermaster Hasana
5525|Free Knot!||||54||Knot Thimblejack
5526|Shards of the Felvine||||56|1450|Rabine Saturna
5527|A Reliquary of Purity||||56|1450|Rabine Saturna
5531|Betina Bigglezink||||57|1423|Leonid Barthalomew the Revered
5534|Kim'jael's "Missing" Equipment||||47|1447|Kim'jael
5537|Skeletal Fragments|A|||55|1422|Alchemist Arbington
5538|Mold Rhymes With...|A|||55|1422|Alchemist Arbington
5541|Ammo for Rumbleshot|A|||5|1426|Loslor Rudge
5544|Carrion Grubbage||||52|1423|Tirion Fordring
5545|A Bundle of Trouble|A|||5|1429|Supervisor Raelen
5561|Kodo Roundup||||30|1443|Smeed Scrabblescrew
5581|Portals of the Legion|H|||32|1443|Taiga Wisemane
5582|Healthy Dragon Scale|||r|55
5721|The Battle of Darrowshire||||55|1422|Chromie
5724|Returning the Lost Satchel|H|||9||Maur Grimtotem
5725|The Power to Destroy...|H|||9|1458|Varimathras
5726|Hidden Enemies (1/5)|H|||9|1454|Thrall
5727|Hidden Enemies (2/5)|H|||9|1454|Thrall
5741|Sceptre of Light||||30|1443|Azore Aldamort
5761|Slaying the Beast|H|||9|1454|Neeru Fireblade
5762|Hemet Nesingwary||||28|1441|Kravel Koalbeard
5763|Hunting in Stranglethorn|H|||28|1443|Roon Wildmane
5781|Of Forgotten Memories||||52|1423|Tirion Fordring
5801|Fire Plume Forged|A|||55|1446
5802|Fire Plume Forged|H|||55|1446
5803|Araj's Scarab|A|||55|1422|Alchemist Arbington
5804|Araj's Scarab|H|||55|1420|Apothecary Dithers
5805|Welcome!||||1
5841|Welcome!||||1
5842|Welcome!||||1
5843|Welcome!||||1
5844|Welcome!||||1
5845|Of Lost Honor||||52|1423|Tirion Fordring
5847|Welcome!||||1
5848|Of Love and Family (2/2)||||52|1422|Artist Renfray
5861|Find Myranda||||52|1423|Tirion Fordring
5862|Scarlet Subterfuge||||52|1422|Myranda the Hag
5881|Calling in the Reserves|H|||23|1442|Maggran Earthbinder
5882|Salve via Hunting (1/2)|A|||48|1448|Arathandris Silversky
5883|Salve via Mining (1/2)|A|||48|1448|Arathandris Silversky
5884|Salve via Gathering (1/2)|A|||48|1448|Arathandris Silversky
5885|Salve via Skinning (1/2)|A|||48|1448|Arathandris Silversky
5886|Salve via Disenchanting (1/2)|A|||48|1448|Arathandris Silversky
5887|Salve via Hunting (1/2)|H|||48|1448|Maybess Riverbreeze
5888|Salve via Mining (1/2)|H|||48|1448|Maybess Riverbreeze
5889|Salve via Gathering (1/2)|H|||48|1448|Maybess Riverbreeze
5890|Salve via Skinning (1/2)|H|||48|1448|Maybess Riverbreeze
5891|Salve via Disenchanting (1/2)|H|||48|1448|Maybess Riverbreeze
5892|Irondeep Supplies|A||r||1459|Stormpike Quartermaster
5893|Coldtooth Supplies|H||r||1459|Frostwolf Quartermaster
5901|A Plague Upon Thee (1/3)|H|||48|1420|Mickey Levine
5902|A Plague Upon Thee (2/3)|H|||48|1420
5903|A Plague Upon Thee (1/3)|A|||48|1422|Nathaniel Dumah
5904|A Plague Upon Thee (2/3)|A|||48|1422
5941|Return to Chromie||||50|1423|Carlin Redpath
5942|Hidden Treasures||||50|1423|Pamela Redpath
6001|Body and Heart|A|DRUID||10|1457|Mathrengyl Bearwalker
6002|Body and Heart|H|DRUID||10|1456|Turak Runetotem
6021|Zaeldarr the Outcast||||50|1423|Caretaker Alen
6022|To Kill With Purpose|H|||54|1423|Nathanos Blightcaller
6024|Hameya's Plea||||54|1423
6026|That's Asking A Lot||||54|1423|Smokey LaRue
6027|Book of the Ancients||||30|1443|Azore Aldamort
6028|The Everlook Report|A|||50|1452
6029|The Everlook Report|H|||50|1452
6030|Duke Nicholas Zverenhoff||||50|1452|Gregor Greystone
6031|Runecloth||||40|1448|Meilosh
6032|Sacred Cloth||||40|1448|Meilosh
6041|When Smokey Sings, I Get Violent||||54|1423|Smokey LaRue
6061|Taming the Beast (1/3)|H|HUNTER||10|1412|Yaw Sharpmane
6062|Taming the Beast (1/3)|H|HUNTER||10|1411|Thotar
6063|Taming the Beast (1/3)|A|HUNTER||10|1438|Dazalar
6064|Taming the Beast (1/3)|A|HUNTER||10|1426|Grif Wildheart
6082|Taming the Beast (3/3)|H|HUNTER||10|1411|Thotar
6083|Taming the Beast (2/3)|H|HUNTER||10|1411|Thotar
6084|Taming the Beast (2/3)|A|HUNTER||10|1426|Grif Wildheart
6085|Taming the Beast (3/3)|A|HUNTER||10|1426|Grif Wildheart
6087|Taming the Beast (2/3)|H|HUNTER||10|1412|Yaw Sharpmane
6088|Taming the Beast (3/3)|H|HUNTER||10|1412|Yaw Sharpmane
6101|Taming the Beast (2/3)|A|HUNTER||10|1438|Dazalar
6102|Taming the Beast (3/3)|A|HUNTER||10|1438|Dazalar
6122|The Principal Source|A|DRUID||14|1450|Dendrite Starblaze
6123|Gathering the Cure|A|DRUID||14|1439|Alanndarian Nightsong
6124|Curing the Sick|A|DRUID||14|1439|Alanndarian Nightsong
6127|The Principal Source|H|DRUID||14|1450|Dendrite Starblaze
6128|Gathering the Cure|H|DRUID||14|1413|Tonga Runetotem
6129|Curing the Sick|H|DRUID||14|1413|Tonga Runetotem
6133|The Ranger Lord's Behest|H|||54|1423|Nathanos Blightcaller
6134|Ghost-o-plasm Round Up||||34|1443|Hornizz Brimbuzzle
6135|Duskwing, Oh How I Hate Thee...|H|||56|1423|Nathanos Blightcaller
6142|Clam Bait|H|||31|1443|Mai'Lahii
6145|The Crimson Courier|H|||56|1458|Varimathras
6146|Nathanos' Ruse|H|||56|1423|Nathanos Blightcaller
6161|Claim Rackmore's Treasure!||||30|1443
6162|A Husband's Last Battle|H|||46|1448|Dreka'Sur
6163|Ramstein|H|||55|1423|Nathanos Blightcaller
6164|Augustus' Receipt Book||||50|1423|Augustus the Touched
6181|A Swift Message|A|||10|1436|Quartermaster Lewis
6185|The Eastern Plagues|A|||56|1422|Flint Shadowmore
6261|Dungar Longdrink|A|||10|1453|Osric Strang
6281|Continue to Stormwind|A|||10|1436|Thor
6283|Bloodfury Bloodline|H|||18|1442|Maggran Earthbinder
6284|Arachnophobia|H|||15|1442|Wanted Poster: Besseleth
6285|Return to Lewis|A|||10|1453|Dungar Longdrink
6301|Cycle of Rebirth|H|||17|1442|Tammra Windfield
6321|Supplying the Sepulcher / Supplying Brill|H|||10|1421|Deathguard Podrig
6322|Michael Garrett|H|||10|1458|Gordon Wendham
6323|Ride to the Undercity|H|||10|1421|Karos Razok
6324|Return to Podrig|H|||10|1415|Michael Garrett
6341|The Bounty of Teldrassil / To Darnassus|A|||10|1438|Nessa Shadowsong
6342|Flight to Auberdine / An Unexpected Gift|A|||10|1438|Vesprystus
6343|Return to Nessa|A|||10|1439|Laird
6361|A Bundle of Hides|H|||10|1413|Jahan Hawkwing
6362|Ride to Thunder Bluff|H|||10|1413|Devrak
6363|Tal the Wind Rider Master|H|||10|1456|Ahanu
6364|Return to Jahan / Return to Varg|H|||10|1456|Tal
6365|Meats to Orgrimmar|H|||10|1413|Zargh
6381|New Life|H|||17|1442|Tammra Windfield
6384|Ride to Orgrimmar|H|||10|1413|Devrak
6385|Doras the Wind Rider Master|H|||10|1454|Innkeeper Gryshka
6386|Return to the Crossroads.|H|||10|1454|Doras
6387|Honor Students|A|||10|1432|Brock Stoneseeker
6388|Gryth Thurden|A|||10|1455|Golnir Bouldertoe
6389|A Plague Upon Thee (3/3)|A|||48|1422
6390|A Plague Upon Thee (3/3)|H|||48|1422
6391|Ride to Ironforge|A|||10|1432|Thorgrum Borrelson
6392|Return to Brock|A|||10|1455|Gryth Thurden
6393|Elemental War|H|||19|1442|Tsunaman
6394|Thazz'ril's Pick|H|||3|1411|Foreman Thazz'ril
6395|Marla's Last Wish|H|||3|1420|Novice Elreth
6421|Boulderslide Ravine|H|||14|1442|Mor'rogal
6441|Satyr Horns|H|||21|1440|Pixel
6442|Naga at the Zoram Strand|H|||14|1440|Marukai
6462|Troll Charm|H|||19|1440|Mitsuwa
6481|Earthen Arise|H|||14|1442|Mor'rogal
6501|The Dragon's Eye|A|||50|1453|Highlord Bolvar Fordragon
6502|Drakefire Amulet|A|||50|1452|Haleh
6504|The Lost Pages|H|||23|1440|Gurda Ragescar
6521|An Unholy Alliance (2/2)|H|||28|1458|Varimathras
6522|An Unholy Alliance (1/2)|H|||28
6543|The Warsong Reports|H|||17|1413|Kadrak
6545|Warsong Runner Update|H||r||1440|Warsong Runner
6546|Warsong Outrider Update|H||r||1440|Warsong Outrider
6547|Warsong Scout Update|H||r||1440|Warsong Scout
6561|Blackfathom Villainy|H|||18||Argent Guard Thaelrid
6563|The Essence of Aku'Mai|H|||17|1440|Je'neu Sancrea
6564|Allegiance to the Old Gods (1/2)|H|||17
6568|The Testament of Rexxar|H|||55|1443|Rexxar
6569|Oculus Illusions|H|||55|1422|Myranda the Hag
6570|Emberstrife|H|||55|1422|Myranda the Hag
6571|Warsong Supplies|H|||22|1440|Locke Okarr
6581|Warsong Saw Blades|H||r|22|1440|Pixel
6582|The Test of Skulls, Scryer|H|||55|1445|Emberstrife
6583|The Test of Skulls, Somnus|H|||55|1445|Emberstrife
6584|The Test of Skulls, Chronalis|H|||55|1445|Emberstrife
6585|The Test of Skulls, Axtroz|H|||55|1445|Emberstrife
6601|Ascension...|H|||55|1445|Emberstrife
6602|Blood of the Black Dragon Champion|H|||55|1443|Rexxar
6607|Nat Pagle, Angler Extreme||||35|1445|Nat Pagle
6610|Clamlette Surprise||||35|1446|Dirge Quikcleave
6621|King of the Foulweald|H|||21|1440|Karang Amakkar
6622|Triage|H|||35|1417|Doctor Gregory Victor
6624|Triage|A|||35|1445|Doctor Gustaf VanHowzen
6661|Deeprun Rat Roundup|A|||10||Monty
6662|Me Brother, Nipsy|A|||10||Monty
6681|The Manor, Ravenholdt||ROGUE||24
6701|Syndicate Emblems||ROGUE|r|24|1416|Ravenholdt Guard
6741|More Booty!|H||r||1459|Smith Regzar
6781|More Armor Scraps|A||r||1459|Murgot Deepforge
6801|Lokholar the Ice Lord|H||r||1459|Primalist Thurloga
6804|Poisoned Water||||55
6821|Eye of the Emberseer||||55
6824|Hands of the Enemy||||55
6825|Call of Air - Guse's Fleet|H||r||1459|Wing Commander Guse
6826|Call of Air - Jeztor's Fleet|H||r||1459|Wing Commander Jeztor
6827|Call of Air - Mulverick's Fleet|H||r||1459|Wing Commander Mulverick
6844|Umber, Archivist||||54|1451|Layo Starstrike
6881|Ivus the Forest Lord|A||r||1459|Arch Druid Renferal
6921|Amongst the Ruins|H|||21|1440|Je'neu Sancrea
6922|Baron Aquanis|H|||21
6941|Call of Air - Vipore's Fleet|A||r||1459|Wing Commander Vipore
6942|Call of Air - Slidore's Fleet|A||r||1459|Wing Commander Slidore
6943|Call of Air - Ichman's Fleet|A||r||1459|Wing Commander Ichman
6962|Treats for Great-father Winter|H|||10|1454|Great-father Winter
6964|The Reason for the Season|H||y|10|1454|Furmund
6981|The Glowing Shard|||||1413|Sputtervalve
6982|Coldtooth Supplies|A||r||1459|Stormpike Quartermaster
6983|You're a Mean One...|H|||30|1416
6985|Irondeep Supplies|H||r||1459|Frostwolf Quartermaster
7001|Empty Stables|H||r||1459|Frostwolf Stable Master
7002|Ram Hide Harnesses|H||r||1459|Frostwolf Wolf Rider Commander
7003|Zapped Giants||||45|1444|Zorbin Fandazzle
7025|Treats for Greatfather Winter|A|||10|1455|Greatfather Winter
7026|Ram Riding Harnesses|A||r||1459|Stormpike Ram Rider Commander
7027|Empty Stables|A||r||1459|Stormpike Stable Master
7028|Twisted Evils||||41|1443|Willow
7029|Vyletongue Corruption|H|||41|1443|Vark Battlescar
7041|Vyletongue Corruption|A|||41|1443|Talendria
7043|You're a Mean One...|A|||30|1416
7044|Legends of Maraudon||||41|1443|Cavindra
7046|The Scepter of Celebras||||41||Celebras the Redeemed
7061|The Feast of Winter Veil|H||y|10|1454|Sagorne Creststrider
7062|The Reason for the Season|A||y|10|1455|Goli Krumn
7063|The Feast of Winter Veil|A||y|10|1455|Historian Karnik
7066|Seed of Life||||39||Zaetar's Spirit
7067|The Pariah's Instructions||||39|1443|Centaur Pariah
7068|Shadowshard Fragments|H|||39|1454|Uthel'nay
7070|Shadowshard Fragments|A|||39|1445|Archmage Tervosh
7161|Proving Grounds|H||||1416|Warmaster Laggrond
7162|Proving Grounds|A||||1416|Lieutenant Haggerdin
7163|Rise and Be Recognized|H||||1416|Warmaster Laggrond
7164|Honored Amongst the Clan|H||||1416|Warmaster Laggrond
7165|Earned Reverence|H||||1416|Warmaster Laggrond
7166|Legendary Heroes|H||||1416|Warmaster Laggrond
7167|The Eye of Command|H||||1416|Warmaster Laggrond
7168|Rise and Be Recognized|A||||1416|Lieutenant Haggerdin
7169|Honored Amongst the Guard|A||||1416|Lieutenant Haggerdin
7170|Earned Reverence|A||||1416|Lieutenant Haggerdin
7171|Legendary Heroes|A||||1416|Lieutenant Haggerdin
7172|The Eye of Command|A||||1416|Lieutenant Haggerdin
7201|The Last Element|H|||50|1418|Shadowmage Vivian Lagrave
7223|Armor Scraps|A||||1459|Murgot Deepforge
7224|Enemy Booty|H||||1459|Smith Regzar
7321|Soothing Turtle Bisque|H|||28|1424|Christoph Jeffcoat
7341|A Fair Trade|H||r|52|1454|Bounty Hunter Kolark
7342|Arrows Are For Sissies|A||r|52|1455|Artilleryman Sheldonore
7361|Favor Amongst the Darkspear|H|||51
7362|Ally of the Tauren|H|||51
7363|The Human Condition|H|||51
7364|Gnomeregan Bounty|A|||51
7365|Staghelm's Requiem|A|||51
7366|The Archbishop's Mercy|A|||51
7383|Crown of the Earth (5/6)|A||||1438|Corithras Moonrage
7385|A Gallon of Blood|H||r||1459|Primalist Thurloga
7386|Crystal Cluster|A||r||1459|Arch Druid Renferal
7401|Wanted: DWARVES!|H|||51
7402|Wanted: ORCS!|A|||51
7429|Free Knot!|||r|54||Knot Thimblejack
7441|Pusillin and the Elder Azj'Tordin||||54|1444|Azj'Tordin
7463|Arcane Refreshment||MAGE||60||Lorekeeper Lydros
7483|Libram of Rapidity|||r|57||Lorekeeper Lydros
7484|Libram of Focus|||r|57||Lorekeeper Lydros
7485|Libram of Protection|||r|57||Lorekeeper Lydros
7487|Attunement to the Core||||55
7488|Lethtendris's Web|A|||54|1444|Latronicus Moonspear
7489|Lethtendris's Web|H|||54|1444|Talo Thornhoof
7490|Victory for the Horde|H|||60
7495|Victory for the Alliance|A|||60
7498|Garona: A Study on Stealth and Treachery||ROGUE||54||Lorekeeper Kildrath
7499|Codex of Defense||WARRIOR||54||Lorekeeper Kildrath
7500|The Arcanist's Cookbook||MAGE||54||Lorekeeper Kildrath
7501|The Light and How To Swing It||PALADIN||54||Lorekeeper Mykos
7502|Harnessing Shadows||WARLOCK||54||Lorekeeper Mykos
7503|The Greatest Race of Hunters||HUNTER||54||Lorekeeper Mykos
7504|Holy Bologna: What the Light Won't Tell You||PRIEST||54||Lorekeeper Javon
7505|Frost Shock and You||SHAMAN||54||Lorekeeper Javon
7506|The Emerald Dream...||DRUID||54||Lorekeeper Javon
7507|Nostro's Compendium||WARRIOR+PALADIN||60
7508|The Forging of Quel'Serrar||WARRIOR+PALADIN||60||Lorekeeper Lydros
7509|The Forging of Quel'Serrar||WARRIOR+PALADIN||60||Lorekeeper Lydros
7521|Thunderaan the Windseeker||||60
7563|Rage of Blood||WARLOCK||60|1428|Mor'zul Bloodbringer
7564|Wildeyes||WARLOCK||60|1428|Mor'zul Bloodbringer
7581|The Prison's Bindings||WARLOCK||60|1419|Daio the Decrepit
7582|The Prison's Casing||WARLOCK||60|1419|Daio the Decrepit
7583|Suppression||WARLOCK||60|1419|Daio the Decrepit
7602|Flawless Fel Essence||WARLOCK||50|1448|Impsy
7603|Kroshius' Infernal Core||WARLOCK||50|1448|Impsy
7604|A Binding Contract||||60
7622|The Balance of Light and Shadow||PRIEST||60|1423|Eris Havenfire
7623|Lord Banehollow||WARLOCK||60|1428|Gorzeeki Wildeyes
7624|Ulathek the Traitor||WARLOCK||60|1448|Lord Banehollow
7625|Xorothian Stardust||WARLOCK||60|1448|Lord Banehollow
7626|Bell of Dethmoora||WARLOCK||60|1428|Mor'zul Bloodbringer
7627|Wheel of the Black March||WARLOCK||60|1428|Mor'zul Bloodbringer
7628|Doomsday Candle||WARLOCK||60|1428|Mor'zul Bloodbringer
7629|Imp Delivery||WARLOCK||60|1428|Gorzeeki Wildeyes
7630|Arcanite||WARLOCK||60|1428|Gorzeeki Wildeyes
7631|Dreadsteed of Xoroth||WARLOCK||60|1428|Mor'zul Bloodbringer
7632|The Ancient Leaf||HUNTER||60
7634|Ancient Sinew Wrapped Lamina||HUNTER||60
7635|A Proper String||HUNTER||60
7639|To Show Due Judgment|A|PALADIN||60|1455|High Priest Rohan
7640|Exorcising Terrordale|A|PALADIN||60|1453|Lord Grayson Shadowbreaker
7642|Collection of Goods|A|PALADIN||60|1453|Grimand Elmore
7643|Ancient Equine Spirit|A|PALADIN||60|1453|Lord Grayson Shadowbreaker
7644|Blessed Arcanite Barding|A|PALADIN||60|1453|Ancient Equine Spirit
7645|Ancient Equine Spirit|A|PALADIN|r||1424|Merideth Carlson
7646|The Divination Scryer|A|PALADIN||60|1453|Lord Grayson Shadowbreaker
7647|Judgment and Redemption|A|PALADIN||60|1453|Lord Grayson Shadowbreaker
7648|Grimand's Finest Work|A|PALADIN||60|1453|Grimand Elmore
7649|Enchanted Thorium Platemail: Volume I||||50
7650|Enchanted Thorium Platemail: Volume II||||50
7651|Enchanted Thorium Platemail: Volume III||||50
7653|Imperial Plate Belt||||50|1446|Derotain Mudsipper
7654|Imperial Plate Boots||||50|1446|Derotain Mudsipper
7655|Imperial Plate Bracer||||50|1446|Derotain Mudsipper
7656|Imperial Plate Chest||||50|1446|Derotain Mudsipper
7657|Imperial Plate Helm||||50|1446|Derotain Mudsipper
7658|Imperial Plate Leggings||||50|1446|Derotain Mudsipper
7659|Imperial Plate Shoulders||||50|1446|Derotain Mudsipper
7666|Again Into the Great Ossuary|A|PALADIN|r|60|1453|Lord Grayson Shadowbreaker
7667|Material Assistance|H|SHAMAN||58|1454|Sagorne Creststrider
7668|The Darkreaver Menace|H|SHAMAN||55|1454|Sagorne Creststrider
7669|Again Into the Great Ossuary|H|SHAMAN|r|60|1454|Sagorne Creststrider
7701|WANTED: Overseer Maltorius||||45|1427|Wanted/Missing/Lost & Found
7703|Unfinished Gordok Business||||60||Captain Kromcrush
7704|Look at the Size of It!||||45
7721|Fuel for the Zapping||||45|1444|Zorbin Fandazzle
7722|What the Flux?||||45|1427|Master Smith Burninate
7725|Again With the Zapped Giants|||r|45|1444|Zorbin Fandazzle
7726|Refuel for the Zapping|||r|45|1444|Zorbin Fandazzle
7728|STOLEN: Smithing Tuyere and Lookout's Spyglass||||45|1427|Wanted/Missing/Lost & Found
7730|Zukk'ash Infestation|H|||39|1444|Hadoken Swiftstrider
7731|Stinglasher|H|||39|1444|Hadoken Swiftstrider
7732|Zukk'ash Report|H|||39|1444|Hadoken Swiftstrider
7733|Improved Quality|A|||40|1444|Pratt McGrubben
7734|Improved Quality|H|||40|1444|Jangdor Swiftstrider
7735|Pristine Yeti Hide|A||r|40
7738|Perfect Yeti Hide|H||r|40|1444
7761|Blackhand's Command||||55|1428|Drakkisath's Brand
7781|The Lord of Blackrock||||60
7783|The Lord of Blackrock||||60
7785|Examine the Vessel||||60
7786|Thunderaan the Windseeker||||60
7787|Rise, Thunderfury!||||60
7788|Vanquish the Invaders!|A|||20
7789|Quell the Silverwing Usurpers|H|||20
7791|A Donation of Wool|A|||12|1453|Clavicus Knavingham
7792|A Donation of Wool|A|||12|1457|Raedon Duskstriker
7793|A Donation of Silk|A|||26|1453|Clavicus Knavingham
7794|A Donation of Mageweave|A|||40|1453|Clavicus Knavingham
7795|A Donation of Runecloth|A|||50|1453|Clavicus Knavingham
7796|Additional Runecloth|A||r|50|1453|Clavicus Knavingham
7798|A Donation of Silk|A|||26|1457|Raedon Duskstriker
7799|A Donation of Mageweave|A|||40|1457|Raedon Duskstriker
7800|A Donation of Runecloth|A|||50|1457|Raedon Duskstriker
7801|Additional Runecloth|A||r|50|1457|Raedon Duskstriker
7802|A Donation of Wool|A|||12|1455|Mistina Steelshield
7803|A Donation of Silk|A|||26|1455|Mistina Steelshield
7804|A Donation of Mageweave|A|||40|1455|Mistina Steelshield
7805|A Donation of Runecloth|A|||50|1455|Mistina Steelshield
7806|Additional Runecloth|A||r|50|1455|Mistina Steelshield
7807|A Donation of Wool|A|||12|1455|Bubulo Acerbus
7808|A Donation of Silk|A|||26|1455|Bubulo Acerbus
7809|A Donation of Mageweave|A|||40|1455|Bubulo Acerbus
7810|Arena Master|||||1434
7811|A Donation of Runecloth|A|||50|1455|Bubulo Acerbus
7812|Additional Runecloth|A||r|50|1455|Bubulo Acerbus
7813|A Donation of Wool|H|||12|1458|Ralston Farnsley
7814|A Donation of Silk|H|||26|1458|Ralston Farnsley
7816|Gammerita, Mon!|H|||44|1425|Katoom the Angler
7817|A Donation of Mageweave|H|||40|1458|Ralston Farnsley
7818|A Donation of Runecloth|H|||50|1458|Ralston Farnsley
7819|Additional Runecloth|H||r|50|1458|Ralston Farnsley
7820|A Donation of Wool|H|||12|1456|Rumstag Proudstrider
7821|A Donation of Silk|H|||26|1456|Rumstag Proudstrider
7822|A Donation of Mageweave|H|||40|1456|Rumstag Proudstrider
7823|A Donation of Runecloth|H|||50|1456|Rumstag Proudstrider
7824|A Donation of Runecloth|H|||50|1454|Rashona Straglash
7825|Additional Runecloth|H||r|50|1456|Rumstag Proudstrider
7826|A Donation of Wool|H|||12|1454|Rashona Straglash
7827|A Donation of Silk|H|||26|1454|Rashona Straglash
7830|Avenging the Fallen|H|||44|1425|Huntsman Markhor
7831|A Donation of Mageweave|H|||40|1454|Rashona Straglash
7832|Additional Runecloth|H||r|50|1454|Rashona Straglash
7833|A Donation of Wool|H|||12|1454|Vehena
7834|A Donation of Silk|H|||26|1454|Vehena
7835|A Donation of Mageweave|H|||40|1454|Vehena
7836|A Donation of Runecloth|H|||50|1454|Vehena
7837|Additional Runecloth|H||r|50|1454|Vehena
7838|Arena Grandmaster|||r||1434|Short John Mithril
7839|Vilebranch Hooligans|H|||44|1425|Smith Slagtree
7840|Lard Lost His Lunch|H|||44|1425|Lard
7842|Another Message to the Wildhammer|H|||44|1425|Otho Moji'ko
7843|The Final Message to the Wildhammer|H|||44|1425|Otho Moji'ko
7846|Recover the Key!|H|||46|1425|Elder Torntusk
7848|Attunement to the Core||||55
7849|Separation Anxiety|H|||46|1425|Huntsman Markhor
7850|Dark Vessels|H|||46|1425|Primal Torntusk
7871|Vanquish the Invaders!|A|||30
7872|Vanquish the Invaders!|A|||40
7873|Vanquish the Invaders!|A|||50
7874|Quell the Silverwing Usurpers|H|||30
7875|Quell the Silverwing Usurpers|H|||40
7876|Quell the Silverwing Usurpers|H|||50
7881|Carnival Boots|||r||1429|Chronos
7882|Carnival Jerkins|||r|10|1429|Chronos
7883|The World's Largest Gnome!|||r|20|1429|Chronos
7884|Crocolisk Boy and the Bearded Murloc|||r|30|1429|Chronos
7885|Armor Kits|||r|40|1429|Chronos
7889|Coarse Weightstone|||r||1429|Kerri Hicks
7890|Heavy Grinding Stone|||r|10|1429|Kerri Hicks
7891|Green Iron Bracers|||r|20|1429|Kerri Hicks
7892|Big Black Mace|||r|30|1429|Kerri Hicks
7893|Rituals of Strength|||r|40|1429|Kerri Hicks
7894|Copper Modulator|||r||1429|Rinling
7895|Whirring Bronze Gizmo|||r|10|1429|Rinling
7896|Green Fireworks|||r|20|1429|Rinling
7897|Mechanical Repair Kits|||r|30|1429|Rinling
7898|Thorium Widgets|||r|40|1429|Rinling
7899|Small Furry Paws|||r||1429|Yebb Neblegear
7900|Torn Bear Pelts|||r|10|1429|Yebb Neblegear
7901|Soft Bushy Tails|||r|20|1429|Yebb Neblegear
7902|Vibrant Plumes|||r|30|1429|Yebb Neblegear
7903|Evil Bat Eyes|||r|40|1429|Yebb Neblegear
7905|The Darkmoon Faire|A|||6|1455|Melnan Darkstone
7907|Darkmoon Beast Deck|||r||1429
7926|The Darkmoon Faire|H|||6|1454|Kruban Darkblade
7927|Darkmoon Portals Deck|||r||1429
7928|Darkmoon Warlords Deck|||r||1429
7929|Darkmoon Elementals Deck|||r||1429
7937|Your Fortune Awaits You...|||r|10|1429|Mysterious Eastvale Haystack
7938|Your Fortune Awaits You...|||r|10||Mysterious Deadmines Chest
7939|More Dense Grinding Stones (Not Really)|||r|40|1429|Kerri Hicks
7941|More Armor Kits (Not Really)|||r|40|1429|Chronos
7942|More Thorium Widgets (Not Really)|||r|40|1429|Rinling
7943|More Bat Eyes (Not Really)|||r|40|1429|Yebb Neblegear
7944|Your Fortune Awaits You...|||r|10||Mysterious Wailing Caverns Chest
7945|Your Fortune Awaits You...|||r|10|1412|Mysterious Tree Stump
7946|Spawn of Jubjub|||r|10|1429|Morja
7962|Wabbit Pelts||||1
8042|Strength of Mount Mugamba||WARRIOR||58
8043|Strength of Mount Mugamba||WARRIOR||58
8044|The Rage of Mugamba||WARRIOR||58
8046|The Heathen's Brand||PALADIN||58
8047|The Heathen's Brand||PALADIN||58
8048|The Hero's Brand||PALADIN||58
8050|The Eye of Zuldazar||PRIEST||58
8051|The Eye of Zuldazar||PRIEST||58
8052|The All-Seeing Eye of Zuldazar||PRIEST||58
8053|Paragons of Power: The Freethinker's Armguards||PALADIN||58
8054|Paragons of Power: The Freethinker's Belt||PALADIN||58
8055|Paragons of Power: The Freethinker's Breastplate||PALADIN||58
8056|Paragons of Power: The Augur's Bracers||SHAMAN||58
8057|Paragons of Power: The Haruspex's Bracers||DRUID||58
8058|Paragons of Power: The Vindicator's Armguards||WARRIOR||58
8059|Paragons of Power: The Demoniac's Wraps||WARLOCK||58
8060|Paragons of Power: The Illusionist's Wraps||MAGE||58
8061|Paragons of Power: The Confessor's Wraps||PRIEST||58
8062|Paragons of Power: The Predator's Bracers||HUNTER||58
8063|Paragons of Power: The Madcap's Bracers||ROGUE||58
8064|Paragons of Power: The Haruspex's Belt||DRUID||58
8065|Paragons of Power: The Haruspex's Tunic||DRUID||58
8066|Paragons of Power: The Predator's Belt||HUNTER||60
8067|Paragons of Power: The Predator's Mantle||HUNTER||60
8068|Paragons of Power: The Illusionist's Mantle||MAGE||60
8069|Paragons of Power: The Illusionist's Robes||MAGE||60
8070|Paragons of Power: The Confessor's Bindings||PRIEST||60
8071|Paragons of Power: The Confessor's Mantle||PRIEST||60
8072|Paragons of Power: The Madcap's Mantle||ROGUE||60
8073|Paragons of Power: The Madcap's Tunic||ROGUE||60
8074|Paragons of Power: The Augur's Belt||SHAMAN||60
8075|Paragons of Power: The Augur's Hauberk||SHAMAN||60
8076|Paragons of Power: The Demoniac's Mantle||WARLOCK||60
8077|Paragons of Power: The Demoniac's Robes||WARLOCK||60
8078|Paragons of Power: The Vindicator's Belt||WARRIOR||60
8079|Paragons of Power: The Vindicator's Breastplate||WARRIOR||60
8080|Arathi Basin Mark of Honor!|A|||50
8102|The Pebble of Kajaro||MAGE||58
8103|The Pebble of Kajaro||MAGE||58
8104|The Jewel of Kajaro||MAGE||58
8107|Kezan's Taint||WARLOCK||58
8108|Kezan's Taint||WARLOCK||58
8109|Kezan's Unstoppable Taint||WARLOCK||58
8111|Enchanted South Seas Kelp||DRUID||58
8112|Enchanted South Seas Kelp||DRUID||58
8113|Pristine Enchanted South Seas Kelp||DRUID||58
8117|Vision of Voodress||SHAMAN||58
8118|Vision of Voodress||SHAMAN||58
8119|The Unmarred Vision of Voodress||SHAMAN||58
8123|Cut Arathor Supply Lines|H|||50
8142|Zandalarian Shadow Talisman||ROGUE||58
8143|Zandalarian Shadow Talisman||ROGUE||58
8144|Zandalarian Shadow Mastery Talisman||ROGUE||58
8146|The Maelstrom's Tendril||HUNTER||58
8147|The Maelstrom's Tendril||HUNTER||58
8148|Maelstrom's Wrath||HUNTER||58
8149|Honoring a Hero|A||y|30|1426|Wagner Hammerstrike
8150|Honoring a Hero|H||y|30|1411|Javnir Nashak
8152|Rapid Escape||||53|1423|Argent Wayfinder
8153|Courser Antlers||HUNTER||50|1447|Ogtinc
8154|Arathi Basin Resources!|A|||40
8155|Arathi Basin Resources!|A|||20
8156|Arathi Basin Resources!|A|||30
8160|Cut Arathor Supply Lines|H|||40
8161|Cut Arathor Supply Lines|H|||30
8162|Cut Arathor Supply Lines|H|||20
8183|The Heart of Hakkar||||58
8193|Master Angler / Grand Prize|||r||1434|Riggle Bassbait
8194|Apprentice Angler|||r||1434|Jang
8201|A Collection of Heads||||58
8221|Rare Fish - Keefer's Angelfish|||r||1434|Fishbot 5000
8222|Glowing Scorpid Blood|||r|40|1429|Yebb Neblegear
8223|More Glowing Scorpid Blood (Not Really)|||r|40|1429|Yebb Neblegear
8224|Rare Fish - Dezian Angelfish|||r||1434|Fishbot 5000
8225|Rare Fish - Brownell's Blue Striped Racer|||r||1434|Fishbot 5000
8227|Nat's Measuring Tape||||58
8231|Wavethrashing||HUNTER||50|1447|Ogtinc
8232|The Green Drake||HUNTER||50|1447|Ogtinc
8234|Sealed Azure Bag||ROGUE||50|1416|Lord Jorach Ravenholdt
8235|Encoded Fragments||ROGUE||50|1447|Archmage Xylem
8236|The Azure Key||ROGUE||50|1447|Archmage Xylem
8249|Junkboxes Needed (1/2)||||50|1416|Fahrad
8251|Magic Dust||MAGE||50|1447|Archmage Xylem
8252|The Siren's Coral||MAGE||50|1447|Archmage Xylem
8253|Destroy Morphaz||MAGE||50|1447|Archmage Xylem
8255|Of Coursers We Know||PRIEST||50|1447|Ogtinc
8256|The Ichor of Undeath||PRIEST||50|1447|Ogtinc
8257|Blood of Morphaz||PRIEST||50|1447|Ogtinc
8258|The Darkreaver Menace|H|SHAMAN||55|1454|Sagorne Creststrider
8266|Ribbons of Sacrifice|A|||10
8268|Ribbons of Sacrifice|H|||10
8277|Deadly Desert Venom||||54|1451|Beetix Ficklespragg
8278|Noggle's Last Hope||||54|1451|Beetix Ficklespragg
8279|The Twilight Lexicon||||54|1451|Hermit Ortell
8282|Noggle's Lost Satchel||||54|1451|Noggle Ficklespragg
8283|Wanted - Deathclasp, Terror of the Sands||||54|1451|Wanted Poster: Deathclasp
8284|The Twilight Mystery||||54|1451|Geologist Larksbane
8285|The Deserter||||54|1451|Geologist Larksbane
8287|A Terrible Purpose||||40|1451|Hermit Ortell
8288|Only One May Rise||||60
8290|Vanquish the Invaders||||10
8291|Vanquish the Invaders!|A|||60
8294|Quell the Silverwing Usurpers|H|||60
8295|Quell the Silverwing Usurpers||||10
8297|Arathi Basin Resources!|A|||60
8299|Cut Arathor Supply Lines|H|||60
8301|The Path of the Righteous||||60
8308|Brann Bronzebeard's Lost Letter||||58
8309|Glyph Chasing||||58|1451|Rutgar Glyphshaper
8310|Breaking the Code||||58|1451|Frankal Stonebridge
8311|Hallow's End Treats for Jesper!|A||y|10|1453|Jesper
8312|Hallow's End Treats for Spoops!|H||y|10|1454|Spoops
8313|Sharing the Knowledge||||54|1451|Sandy Cookbook
8314|Unraveling the Mystery||||58|1451|Rutgar Glyphshaper
8315|The Calling||||54|1451|Geologist Larksbane
8317|Kitchen Assistance||||54|1451|Calandrath
8318|Secret Communication||||57|1451|Bor Wildmane
8319|Encrypted Twilight Texts|||r|57|1451|Bor Wildmane
8321|Vyral the Vile||||60|1451|Huum Wildmane
8322|Rotten Eggs|H||y|30|1420|Darkcaller Yanka
8323|True Believers||||54|1451|Hermit Ortell
8324|Still Believing|||r|54|1451|Hermit Ortell
8332|Dukes of the Council||||54|1451|Aurel Goldleaf
8333|Medallion of Station|||r|54|1451|Aurel Goldleaf
8341|Lords of the Council||||54|1451|Aurel Goldleaf
8342|Twilight Ring of Lordship|||r|54|1451|Aurel Goldleaf
8348|Signet of the Dukes||||54|1451|Bor Wildmane
8352|Scepter of the Council||||54|1451|Bor Wildmane
8361|Abyssal Contacts||||60|1451|Bor Wildmane
8362|Abyssal Crests|||r|60|1451|Bor Wildmane
8363|Abyssal Signets|||r|54|1451|Bor Wildmane
8364|Abyssal Scepters|||r|54|1451|Bor Wildmane
8365|Pirate Hats Ahoy!||||40|1446|Haughty Modiste
8367|For Great Honor|H|||51||Horde Warbringer
8368|Battle of Warsong Gulch|H|||10||Horde Warbringer
8369|Invaders of Alterac Valley|H|||||Horde Warbringer
8370|Conquering Arathi Basin|H|||20||Horde Warbringer
8371|Concerted Efforts|A|||51||Alliance Brigadier General
8372|Fight for Warsong Gulch|A|||10||Alliance Brigadier General
8373|The Power of Pine|A||y|25|1424|Sergeant Hartman
8374|Claiming Arathi Basin|A|||20||Alliance Brigadier General
8375|Remember Alterac Valley!|A|||||Alliance Brigadier General
8383|Remember Alterac Valley!|A||r|||Alliance Brigadier General
8384|Claiming Arathi Basin|A||r|20||Alliance Brigadier General
8385|Concerted Efforts|A||r|51||Alliance Brigadier General
8386|Fight for Warsong Gulch|A||r|10||Alliance Brigadier General
8387|Invaders of Alterac Valley|H||r|||Horde Warbringer
8388|For Great Honor|H||r|51||Horde Warbringer
8389|Battle of Warsong Gulch|H||r|10||Horde Warbringer
8390|Conquering Arathi Basin|H||r|20||Horde Warbringer
8391|Claiming Arathi Basin|A||r|30||Alliance Brigadier General
8392|Claiming Arathi Basin|A||r|40||Alliance Brigadier General
8393|Claiming Arathi Basin|A|||30||Alliance Brigadier General
8394|Claiming Arathi Basin|A|||40||Alliance Brigadier General
8395|Claiming Arathi Basin|A|||50||Alliance Brigadier General
8396|Claiming Arathi Basin|A|||60||Alliance Brigadier General
8397|Claiming Arathi Basin|A||r|50||Alliance Brigadier General
8398|Claiming Arathi Basin|A||r|60||Alliance Brigadier General
8399|Fight for Warsong Gulch|A|||20||Alliance Brigadier General
8400|Fight for Warsong Gulch|A|||30||Alliance Brigadier General
8401|Fight for Warsong Gulch|A|||40||Alliance Brigadier General
8402|Fight for Warsong Gulch|A|||50||Alliance Brigadier General
8403|Fight for Warsong Gulch|A|||60||Alliance Brigadier General
8404|Fight for Warsong Gulch|A||r|20||Alliance Brigadier General
8405|Fight for Warsong Gulch|A||r|30||Alliance Brigadier General
8406|Fight for Warsong Gulch|A||r|40||Alliance Brigadier General
8407|Fight for Warsong Gulch|A||r|50||Alliance Brigadier General
8408|Fight for Warsong Gulch|A||r|60||Alliance Brigadier General
8410|Elemental Mastery|H|SHAMAN||50|1454|Searn Firewarder
8411|Mastering the Elements|A|SHAMAN||50|1416|Bath'rah the Windwatcher
8412|Spirit Totem||SHAMAN||50|1416|Bath'rah the Windwatcher
8413|Da Voodoo||SHAMAN||50|1416|Bath'rah the Windwatcher
8414|Dispelling Evil|A|PALADIN||50|1422|Commander Ashlam Valorfist
8416|Inert Scourgestones|A|PALADIN||50|1422|High Priest Thel'danis
8418|Forging the Mightstone|A|PALADIN||50|1422|Commander Ashlam Valorfist
8419|An Imp's Request|H|WARLOCK||50|1454|Zevrost
8420|Hot and Itchy||WARLOCK||50|1448|Impsy
8421|The Wrong Stuff||WARLOCK||50|1448|Impsy
8422|Trolls of a Feather||WARLOCK||50|1448|Impsy
8425|Voodoo Feathers||WARRIOR||50|1435|Fallen Hero of the Horde
8426|Battle of Warsong Gulch|H|||20||Horde Warbringer
8427|Battle of Warsong Gulch|H|||30||Horde Warbringer
8428|Battle of Warsong Gulch|H|||40||Horde Warbringer
8429|Battle of Warsong Gulch|H|||50||Horde Warbringer
8430|Battle of Warsong Gulch|H|||60||Horde Warbringer
8431|Battle of Warsong Gulch|H||r|20||Horde Warbringer
8432|Battle of Warsong Gulch|H||r|30||Horde Warbringer
8433|Battle of Warsong Gulch|H||r|40||Horde Warbringer
8434|Battle of Warsong Gulch|H||r|50||Horde Warbringer
8435|Battle of Warsong Gulch|H||r|60||Horde Warbringer
8436|Conquering Arathi Basin|H|||30||Horde Warbringer
8437|Conquering Arathi Basin|H|||40||Horde Warbringer
8438|Conquering Arathi Basin|H|||50||Horde Warbringer
8439|Conquering Arathi Basin|H|||60||Horde Warbringer
8440|Conquering Arathi Basin|H||r|30||Horde Warbringer
8441|Conquering Arathi Basin|H||r|40||Horde Warbringer
8442|Conquering Arathi Basin|H||r|50||Horde Warbringer
8443|Conquering Arathi Basin|H||r|60||Horde Warbringer
8446|Shrouded in Nightmare||||60
8458|Completes with The Corrupter (2/5) (1481)|H
8466|Feathers for Grazle|||r|45|1448|Grazle
8467|Feathers for Nafien|||r|45|1448|Nafien
8469|Beads for Salfa|||r|50|1452|Salfa
8470|Deadwood Ritual Totem||||45
8471|Winterfall Ritual Totem||||50
8481|The Root of All Evil||||45|1448|Gorn One Eye
8484|The Brokering of Peace|A|||45|1448
8485|The Brokering of Peace|H|||45|1448
8492|The Alliance Needs Copper Bars!||||1
8494|The Alliance Needs Iron Bars!||||1
8496|Bandages for the Field|A||r|60
8497|Desert Survival Kits|A||r|60
8498|Twilight Battle Orders|||r|60
8499|The Alliance Needs Thorium Bars!||||1
8501|Target: Hive'Ashi Stingers|||r|60
8502|Target: Hive'Ashi Workers|||r|60
8503|The Alliance Needs Stranglekelp!||||1
8505|The Alliance Needs Purple Lotus!||||1
8507|Field Duty|A||r|60|1451|Windcaller Kaldon
8508|Field Duty Papers|A||r||1451|Captain Blackanvil
8509|The Alliance Needs Arthas' Tears!||||1
8511|The Alliance Needs Light Leather!||||1
8513|The Alliance Needs Medium Leather!||||1
8515|The Alliance Needs Thick Leather!||||1
8517|The Alliance Needs Linen Bandages!||||1
8520|The Alliance Needs Silk Bandages!||||1
8522|The Alliance Needs Runecloth Bandages!||||1
8524|The Alliance Needs Rainbow Fin Albacore!||||1
8526|The Alliance Needs Roast Raptor!||||1
8528|The Alliance Needs Spotted Yellowtail!||||1
8530|The Alliance Needs Singed Corestones!||||1
8532|The Horde Needs Copper Bars!||||1
8534|Hive'Zora Scout Report|||r|60
8535|Hoary Templar|||r|60
8536|Earthen Templar|||r|60
8537|Crimson Templar|||r|60
8538|The Four Dukes|||r|60
8539|Target: Hive'Zora Hive Sisters|||r|60
8540|Boots for the Guard|A||r|60
8541|Grinding Stones for the Guard|||r|60
8542|The Horde Needs Tin Bars!||||1
8545|The Horde Needs Mithril Bars!||||1
8548|Volunteer's Battlegear|||r|54|1451|Vargus
8549|The Horde Needs Peacebloom!||||1
8551|The Captain's Chest||||35|1434|Captain Hecklebury Smotts
8554|Facing Negolash||||35|1434|Sprogger
8556|Signet of Unyielding Strength||WARRIOR||60
8557|Drape of Unyielding Strength||WARRIOR||60
8558|Sickle of Unyielding Strength||WARRIOR||60
8572|Veteran's Battlegear|||r|54|1451|Vargus
8573|Champion's Battlegear|||r|54|1451|Vargus
8574|Stalwart's Battlegear|||r|54|1451|Vargus
8575|Azuregos's Magical Ledger||||60
8578|Scrying Goggles? No Problem!||||60
8579|Mortal Champions||||60
8580|The Horde Needs Firebloom!||||1
8582|The Horde Needs Purple Lotus!||||1
8585|The Isle of Dread!||||60
8586|Dirge's Kickin' Chimaerok Chops||||60
8588|The Horde Needs Heavy Leather!||||1
8590|The Horde Needs Thick Leather!||||1
8600|The Horde Needs Rugged Leather!||||1
8604|The Horde Needs Wool Bandages!||||1
8607|The Horde Needs Mageweave Bandages!||||1
8609|The Horde Needs Runecloth Bandages!||||1
8611|The Horde Needs Lean Wolf Steaks!||||1
8613|The Horde Needs Spotted Yellowtail!||||1
8615|The Horde Needs Baked Salmon!||||1
8617|The Horde Needs Singed Corestones!||||1
8620|The Only Prescription||||60
8687|Target: Hive'Zora Tunnelers|||r|60
8689|Shroud of Infinite Wisdom||PRIEST||60
8690|Cloak of the Gathering Storm||SHAMAN||60
8691|Drape of Vaulted Secrets||MAGE||60
8692|Cloak of Unending Life||DRUID||60
8693|Cloak of Veiled Shadows||ROGUE||60
8694|Shroud of Unspoken Names||WARLOCK||60
8695|Cape of Eternal Justice||PALADIN||60
8696|Cloak of the Unseen Path||HUNTER||60
8697|Ring of Infinite Wisdom||PRIEST||60
8698|Ring of the Gathering Storm||SHAMAN||60
8699|Band of Vaulted Secrets||MAGE||60
8700|Band of Unending Life||DRUID||60
8701|Band of Veiled Shadows||ROGUE||60
8702|Ring of Unspoken Names||WARLOCK||60
8703|Ring of Eternal Justice||PALADIN||60
8704|Signet of the Unseen Path||HUNTER||60
8705|Gavel of Infinite Wisdom||PRIEST||60
8706|Hammer of the Gathering Storm||SHAMAN||60
8707|Blade of Vaulted Secrets||MAGE||60
8708|Mace of Unending Life||DRUID||60
8709|Dagger of Veiled Shadows||ROGUE||60
8710|Kris of Unspoken Names||WARLOCK||60
8711|Blade of Eternal Justice||PALADIN||60
8712|Scythe of the Unseen Path||HUNTER||60
8728|The Good News and The Bad News||||60
8729|The Wrath of Neptulon||||60
8730|Nefarius's Corruption||||60
8731|Field Duty|H||r|60|1451|Windcaller Kaldon
8732|Field Duty Papers|H||r|54|1451|Krug Skullsplit
8735|The Nightmare's Corruption||||60
8737|Azure Templar|||r|60
8738|Hive'Regal Scout Report|||r|60
8739|Hive'Ashi Scout Report|||r|60
8740|Twilight Marauders|||r|60
8743|Bang a Gong!||||60
8744|A Carefully Wrapped Present|||y||1455|Carefully Wrapped Present
8746|Metzen the Reindeer|||y|40|1454|Kaymard Copperpinch
8748|The Path of the Protector||||60
8749|The Path of the Protector||||60
8750|The Path of the Protector||||60
8751|The Protector of Kalimdor||||60
8753|The Path of the Conqueror||||60
8754|The Path of the Conqueror||||60
8755|The Path of the Conqueror||||60
8756|The Qiraji Conqueror||||60
8758|The Path of the Invoker||||60
8759|The Path of the Invoker||||60
8760|The Path of the Invoker||||60
8761|The Grand Invoker||||60
8762|Metzen the Reindeer|A||y|40|1455|Wulmort Jinglepocket
8763|The Hero of the Day|A||y|40|1455|Wulmort Jinglepocket
8767|A Gently Shaken Gift|||y|||Gently Shaken Gift
8768|A Gaily Wrapped Present|||y|20|1455|Gaily Wrapped Present
8769|A Ticking Present|||y|40|1455|Ticking Present
8770|Target: Hive'Ashi Defenders|||r|60
8771|Target: Hive'Ashi Sandstalkers|||r|60
8772|Target: Hive'Zora Waywatchers|||r|60
8773|Target: Hive'Zora Reavers|||r|60
8774|Target: Hive'Regal Ambushers|||r|60
8775|Target: Hive'Regal Spitfires|||r|60
8776|Target: Hive'Regal Slavemakers|||r|60
8777|Target: Hive'Regal Burrowers|||r|60
8778|The Ironforge Brigade Needs Explosives!|A||r|60
8779|Scrying Materials|||r|60
8780|Armor Kits for the Field|A||r|60
8781|Arms for the Field|A||r|60
8782|Uniform Supplies|||r|60
8783|Extraordinary Materials|A||r|60
8784|Secrets of the Qiraji
8785|The Orgrimmar Legion Needs Mojo!|H||r|60
8786|Arms for the Field|H||r|60
8787|Armor Kits for the Field|H||r|60
8788|A Gently Shaken Gift||PRIEST+MAGE+WARLOCK+SHAMAN+DRUID|y|||Gently Shaken Gift
8791|The Fall of Ossirian||||60
8799|The Hero of the Day|H||y|40|1454|Kaymard Copperpinch
8801|C'Thun's Legacy||||60
8803|A Festive Gift|||y|10|1455|Festive Gift
8804|Desert Survival Kits|H||r|55
8805|Boots for the Guard|H||r|60
8806|Grinding Stones for the Guard|||r|60
8807|Scrying Materials|||r|60
8808|Uniform Supplies|||r|60
8809|Extraordinary Materials|H||r|60
8810|Bandages for the Field|H||r|60
8829|The Ultimate Deception|||r|60
8856|Desert Survival Kits|||r|60
8860|New Year Celebrations!|A||y|||Wonderform Operator
8861|New Year Celebrations!|H||y|||Wonderform Operator
8862|Elune's Candle|||y|10|1450|Valadar Starsong
8863|Festival Dumplings|||r||1450|Valadar Starsong
8864|Festive Lunar Dresses|||r||1450|Valadar Starsong
8865|Festive Lunar Pant Suits|||y||1450|Valadar Starsong
8869|Sweet Serenity||||50
8876|Small Rockets|||r|25|1450|Fariel Starsong
8877|Firework Launcher|||r|45|1450|Fariel Starsong
8878|Festive Recipes|||r|50|1450|Fariel Starsong
8879|Large Rockets|||r|35|1450|Fariel Starsong
8880|Cluster Rockets|||r|45|1450|Fariel Starsong
8881|Large Cluster Rockets|||r|55|1450|Fariel Starsong
8882|Cluster Launcher|||r|55|1450|Fariel Starsong
8893|The Super Egg-O-Matic|||r|42|1446|Egg-O-Matic
8897|Dearest Colara,|A||y||1453|Lieutenant Jocryn Heldric
8898|Dearest Colara,|A||y||1455|Tormek Stoneriver
8899|Dearest Colara,|A||y||1457|Aldris Fourclouds
8900|Dearest Elenia,|H||y||1454|Orok Deathbane
8901|Dearest Elenia,|H||y||1456|Temma of the Wells
8902|Dearest Elenia,|H||y||1420|Deathguard Tor
8903|Dangerous Love|A||y||1453|Aristan Mottar
8904|Dangerous Love|H||y||1458|Fenstad Argyle
8905|An Earnest Proposition
8906|An Earnest Proposition
8907|An Earnest Proposition
8908|An Earnest Proposition
8909|An Earnest Proposition
8910|An Earnest Proposition
8911|An Earnest Proposition
8912|An Earnest Proposition
8913|An Earnest Proposition
8914|An Earnest Proposition
8915|An Earnest Proposition
8916|An Earnest Proposition
8917|An Earnest Proposition
8918|An Earnest Proposition
8919|An Earnest Proposition
8920|An Earnest Proposition
8921|The Ectoplasmic Distiller||||58|1446|Mux Manascrambler
8922|A Supernatural Device|A|||58|1455|Deliana
8923|A Supernatural Device|H|||58|1454|Mokvar
8924|Hunting for Ectoplasm||||58|1446|Mux Manascrambler
8925|A Portable Power Source||||58|1446|Mux Manascrambler
8928|A Shifty Merchant||||58|1446|Mux Manascrambler
8929|In Search of Anthion|A|||58|1455|Deliana
8930|In Search of Anthion|H|||58|1454|Mokvar
8946|Proof of Life||||58||Ysida Harmon
8947|Anthion's Strange Request||||58|1423|Anthion Harmon
8948|Anthion's Old Friend||||58|1423|Anthion Harmon
8949|Falrin's Vendetta||||58||Falrin Treeshaper
8950|The Instigator's Enchantment||||58||Falrin Treeshaper
8960|Bodley's Unfortunate Fate|A|||58|1455|Deliana
8961|Three Kings of Flame||||58||Bodley
8962|Components of Importance||WARRIOR+MAGE||58||Bodley
8963|Components of Importance||WARLOCK+DRUID||58||Bodley
8964|Components of Importance||HUNTER+ROGUE||58||Bodley
8965|Components of Importance||PALADIN+PRIEST+SHAMAN||58||Bodley
8966|The Left Piece of Lord Valthalak's Amulet||WARRIOR+MAGE||58||Bodley
8967|The Left Piece of Lord Valthalak's Amulet||WARLOCK+DRUID||58||Bodley
8968|The Left Piece of Lord Valthalak's Amulet||HUNTER+ROGUE||58||Bodley
8969|The Left Piece of Lord Valthalak's Amulet||PALADIN+PRIEST+SHAMAN||58||Bodley
8970|I See Alcaz Island In Your Future...||||58||Bodley
8977|Return to Deliana|A|||58|1446
8978|Return to Mokvar|H|||58|1446
8979|Fenstad's Hunch|H||y||1458|Fenstad Argyle
8981|Gift Giving|H||y||1454|Kwee Q. Peddlefeet
8985|More Components of Importance||WARRIOR+ROGUE||58||Bodley
8986|More Components of Importance||DRUID+PALADIN+SHAMAN||58||Bodley
8987|More Components of Importance||PRIEST+MAGE||58||Bodley
8988|More Components of Importance||HUNTER+WARLOCK||58||Bodley
8989|The Right Piece of Lord Valthalak's Amulet||DRUID+PALADIN+SHAMAN||58||Bodley
8990|The Right Piece of Lord Valthalak's Amulet||WARRIOR+ROGUE||58||Bodley
8991|The Right Piece of Lord Valthalak's Amulet||PRIEST+MAGE||58||Bodley
8992|The Right Piece of Lord Valthalak's Amulet||HUNTER+WARLOCK||58||Bodley
8993|Gift Giving|A||y||1457|Kwee Q. Peddlefeet
8994|Final Preparations||||58||Bodley
8995|Mea Culpa, Lord Valthalak||||58||Bodley
8996|Return to Bodley||||58||Spirit of Lord Valthalak
9015|The Challenge||||58||Falrin Treeshaper
9023|The Perfect Poison||||60|1451|Dirk Thunderwood
9024|Aristan's Hunch|A||y||1453|Aristan Mottar
9032|Bodley's Unfortunate Fate|H|||58|1454|Mokvar
9051|Toxic Test||DRUID||50|1449|Torwa Pathfinder
9052|Bloodpetal Poison||DRUID||50|1449|Torwa Pathfinder
9053|A Better Ingredient||DRUID||50|1449|Torwa Pathfinder
9120|The Fall of Kel'Thuzad||||60
9121|The Dread Citadel - Naxxramas||||60
9122|The Dread Citadel - Naxxramas||||60
9124|Cryptstalker Armor Doesn't Make Itself...||||55
9126|Bonescythe Digs||||55
9128|The Elemental Equation||||55
9131|Binding the Dreadnaught||||55
9136|Savage Flora||||55
9141|They Call Me "The Rooster"||||55
9153|Under the Shadow||||50
9178|Craftsman's Writ - Dense Weightstone
9179|Craftsman's Writ - Imperial Plate Chest
9181|Craftsman's Writ - Volcanic Hammer
9182|Craftsman's Writ - Huge Thorium Battleaxe
9183|Craftsman's Writ - Radiant Circlet
9184|Craftsman's Writ - Wicked Leather Headband
9185|Craftsman's Writ - Rugged Armor Kit
9186|Craftsman's Writ - Wicked Leather Belt
9187|Craftsman's Writ - Runic Leather Pants
9188|Craftsman's Writ - Brightcloth Pants
9190|Craftsman's Writ - Runecloth Boots
9191|Craftsman's Writ - Runecloth Bag
9194|Craftsman's Writ - Runecloth Robe
9195|Craftsman's Writ - Goblin Sapper Charge
9196|Craftsman's Writ - Thorium Grenade
9197|Craftsman's Writ - Gnomish Battle Chicken
9198|Craftsman's Writ - Thorium Tube
9200|Craftsman's Writ - Major Mana Potion
9201|Craftsman's Writ - Greater Arcane Protection Potion
9202|Craftsman's Writ - Major Healing Potion
9203|Craftsman's Writ - Flask of Petrification
9204|Craftsman's Writ - Stonescale Eel
9205|Craftsman's Writ - Plated Armorfish
9206|Craftsman's Writ - Lightning Eel
9229|The Fate of Ramaladni||||60
9230|Ramaladni's Icy Grasp||||60
9232|The Only Song I Know...||||60
9233|Omarion's Handbook||||60
9234|Icebane Gauntlets||||60
9235|Icebane Bracers||||60
9236|Icebane Breastplate||||60
9237|Glacial Cloak||||60
9238|Glacial Wrists||||60
9239|Glacial Gloves||||60
9240|Glacial Vest||||60
9241|Polar Bracers||||60
9242|Polar Gloves||||60
9243|Polar Tunic||||60
9244|Icy Scale Bracers||||60
9245|Icy Scale Gauntlets||||60
9246|Icy Scale Breastplate||||60
9247|The Keeper's Call||||1
9248|A Humble Offering||||58|1451|Aurel Goldleaf
9250|Frame of Atiesh||||60
9251|Atiesh, the Befouled Greatstaff||||60
9259|Traitor to the Bloodsail|||r|30|1434|Bloodsail Traitor
9260|Investigate the Scourge of Stormwind|A|||1
9261|Investigate the Scourge of Ironforge|A|||1
9262|Investigate the Scourge of Darnassus|A|||1
9263|Investigate the Scourge of Orgrimmar|H|||1
9264|Investigate the Scourge of Thunder Bluff|H|||1
9265|Investigate the Scourge of the Undercity|H|||1
9266|Making Amends|||r|40|1452|Bronn Fitzwrench
9267|Mending Old Wounds|||r|10|1413|Mupsi Shacklefridd
9268|War at Sea|||r|40|1446|Rumsen Fizzlebrack
9295|Letter from the Front||||45
9299|Note from the Front||||45
9300|Page from the Front||||45
9301|Envelope from the Front||||45
9302|Missive from the Front||||45
9304|Document from the Front||||45
9324|Stealing Orgrimmar's Flame|A||y|50|1454|Flame of Orgrimmar
9325|Stealing Thunder Bluff's Flame|A||y|50|1456|Flame of Thunder Bluff
9326|Stealing the Undercity's Flame|A||y|50|1458|Flame of the Undercity
9330|Stealing Stormwind's Flame|H||y|50|1453|Flame of Stormwind
9331|Stealing Ironforge's Flame|H||y|50|1455|Flame of Ironforge
9332|Stealing Darnassus's Flame|H||y|50|1438|Flame of Darnassus
9338|Allegiance to Cenarion Circle|||r|60|1451|Windcaller Kaldon
9362|Warlord Krellian||MAGE||60|1447|Archmage Xylem
9364|Fragmented Magic||MAGE||60|1447|Archmage Xylem
9556|To The Victor...||||55
65593|Hearts of the Lovers|H|WARLOCK||20|1458|Carendin Halgar
65597|The Binding (Incubus)|H|WARLOCK||20|1458|Carendin Halgar
65602|What Is Love?|A|WARLOCK||20|1453|Gakin the Darkbinder
65603|The Binding (Incubus)|A|WARLOCK||20|1453|Gakin the Darkbinder
65604|The Binding (Incubus)|H|WARLOCK||20|1454|Gan'rul Bloodeye
65610|Wish You Were Here|H|WARLOCK||20|1454|Magar
76156|Stalk With The Earthmother 1/3|H|WARRIOR+SHAMAN+DRUID||4|1456|Boarton Shadetotem
76160|Stalk With The Earthmother 2/3|H|WARRIOR+SHAMAN+DRUID||4|1456|Boarton Shadetotem
76240|Stalk With The Earthmother 3/3|H|WARRIOR+SHAMAN+DRUID||4|1456|Boarton Shadetotem
78088|A Strange Artifact|A|PALADIN||22|1439|Strange Orb
78089|Advice From Stormwind|A|PALADIN||22|1440|Delgren the Purifier
78090|A Second Opinion|A|PALADIN||22|1453|Katherine the Pure
78091|Earning Your Salt|A|PALADIN||22|1453|Ursula Deline
78092|It Must Be Destroyed|A|PALADIN||22|1453|Ursula Deline
78093|Return to Delgren|A|PALADIN||22|1440|Shattered Orb
78124|Nar'thalas Almanac
78127|The Dalaran Digest
78142|Bewitchments and Glamours
78143|Secrets of the Dreamers
78145|Arcanic Systems Manual
78146|Goaz Scrolls
78147|Crimes Against Anatomy
78148|Runes of the Sorceror-Kings
78149|Fury of the Land
78261|The Horn of Xelthos (1/2)||ROGUE|||1421|Dead Drop
78270|Goblin Lockpicks||ROGUE||20|1442|Veenix
78676|The Eye of Bhossca (1/2)||ROGUE||25|1421|Dead Drop
78823|Terror of the Desert Skies (Primitive Drawing)||||26
79091|Archmage Antonidas: The Unabridged Autobiography|A
79092|Archmage Theocritus's Research Journal
79093|Rumi of Gnomeregan: The Collected Works
79094|The Lessons of Ta'zo
79095|The Apothecary's Metaphysical Primer
79096|Ataeric: On Arcane Curiosities
79097|Baxtan: On Destructive Magics
79236|Cherry for Your Thoughts?||||30|1434|Tokal
79358|Storm, Earth, and Fire|A|SHAMAN||30|1417|Veyric Thunderhame
79360|Elemental Aid|H|SHAMAN||30|1441|Rau Cliffrunner
79361|Storm, Earth, and Fire|H|SHAMAN||30|1441|Prate Cloudseer
79362|Grant's Shield|A|||18|1431|Sirra Von'Indi
79363|Silvia's Sword|A|||18|1431|Sirra Von'Indi
79366|Heed My Call|H|SHAMAN||30|1441|Rau Cliffrunner
79442|The Tempest's Weapons|H|SHAMAN||30|1441|Rau Cliffrunner
79535|Basilisks: Should Petrification be Feared?
79677|A Quick Grocery Run||||26|1417|Skonk
79939|The Broken Hammer|A|PALADIN||35|1443|Broken Warhammer
79945|Orders from the Grand Crusader|A|PALADIN||35
79947|Geomancy: The Stone-Cold Truth
79948|Defensive Magics 101
79949|A Web of Lies: Debunking Myths and Legends
79950|Demons and You
79951|Mummies: A Guide to the Unsavory Undead
79952|RwlRwlRwlRwl!
79953|A Luddite's Guide to Caring for Your Demonic Pet
80001|Rekindle|||r||1442|Firepit
80411|The Talisman of Kazdor||ROGUE||45|1416|Fahrad
80453|Best Laid Plans||ROGUE||45|1416|Fahrad
80454|One Last Drop||ROGUE||45|1416|Zan Shivsproket
81766|The Bloody Missive|A|PALADIN||45
81790|Materials of Significance|A|PALADIN||44|1448|Gregory
81917|Chains That Bind||||45|1419|Bloodmage Lynnore
81919|Brought to Heel||||45|1419|Bloodmage Lynnore
81947|Sanguine Sorcery
81949|Legends of the Tidesages
81952|Everyday Etiquette
81953|Stonewrought Design
81954|Venomous Journeys
81955|A Mind of Metal
81956|Conjurer's Codex
82084|A Lesson in Literacy||MAGE||42
82135|The Price of Hope|A|PALADIN||44|1448|Aeonas the Vindicated
84137|Mechanical Romance||||55|1446|Half-Buried Mech
84147|An Earnest Proposition|A|DRUID||58|1455|Deliana
84148|An Earnest Proposition|A|HUNTER||58|1455|Deliana
84149|An Earnest Proposition|A|MAGE||58|1455|Deliana
84150|An Earnest Proposition|A|PALADIN||58|1455|Deliana
84151|An Earnest Proposition|A|PRIEST||58|1455|Deliana
84152|An Earnest Proposition|A|ROGUE||58|1455|Deliana
84153|An Earnest Proposition|A|WARLOCK||58|1455|Deliana
84154|An Earnest Proposition|A|WARRIOR||58|1455|Deliana
84155|An Earnest Proposition|H|DRUID||58|1454|Mokvar
84156|An Earnest Proposition|H|HUNTER||58|1454|Mokvar
84157|An Earnest Proposition|H|MAGE||58|1454|Mokvar
84158|An Earnest Proposition|H|PRIEST||58|1454|Mokvar
84159|An Earnest Proposition|H|ROGUE||58|1454|Mokvar
84160|An Earnest Proposition|H|SHAMAN||58|1454|Mokvar
84161|An Earnest Proposition|H|WARLOCK||58|1454|Mokvar
84162|An Earnest Proposition|H|WARRIOR||58|1454|Mokvar
84181|Anthion's Parting Words|A|MAGE||58|1423
84182|Anthion's Parting Words|A|PALADIN||58|1423|Anthion Harmon
84189|Anthion's Parting Words|H|MAGE||58|1423
84192|Anthion's Parting Words|H|SHAMAN||58|1423|Anthion Harmon
84211|Poacher's Den||||58|1428|Red Bag
84213|Rift Away||||58|1414|Sebastian Jurgens
84318|Oi!||PALADIN||54|1423|Orthas
84319|Oh No Ye Don't!||PALADIN||54|1423|Orthas
84330|A Wee Bit O' Necromancy||PALADIN||54||Orthas
84377|End of the Dark Horde (1/2)|A|||60
84395|Undead Potatoes
84396|Magma or Lava?
84397|Northern Kalimdor - A Comprehensive Guide
84398|A Study of the Light
84399|Ka-Boom!
84400|The Knight and the Lady
84401|Scourge: Undead Menace or Misunderstood?
84402|Necromancy 101
86574|Stonetalon Supply Run|A|||20|1442|Night Elf Courier
86576|Bloodfury Trinkets|H|||18|1442|Maggran Earthbinder
86577|A Sampling of Putrescence||||48|1448|Kelek Skykeeper
86585|Banner of the Fallen|A|||10|1432|Mountaineer Ylva
86611|Stag Lord's Bauble|A|||48|1448|Statue of Malorne
86612|Stag Lord's Bauble|H|||48|1448|Statue of Malorne
86613|Excavation Tools|A|||13|1432|Excavation Tools
86614|Silver of the Waves|A|||13|1432|Discarded Fishing Toolbox
86615|Treaty Obligations|A|||40|1425|Tove Redstone
86616|Repurposed Totems|A|||45|1425|Farseer Maret Firetend
86620|Fledgling Rescue|A|||40|1425|Gryphon Master Talonaxe
86667|Snowbound|A|||10|1432|Grenhild Darktalon
86747|Legashi Horns|||r|47
86757|Slowing the Orc Advance|A|||27|1440|Shandrina
86758|Twisting the Knife|A|||12|1432|Marek Ironheart
86776|Ingredients for the Forge|A|||15|1432|Morhan Coppertongue
86777|Master Feardred||||47|1447|Korsa
86784|Sticks and Bones|H|||4|1420|Deathguard Bartholomew
86812|Transmuted Tincture||||47|1447|Elder Bramblesnap
86813|Potential Panacea||||47|1447|Elder Bramblesnap
86814|Blackmaw Counter-Offensive||||47|1448|Gorn One Eye
86925|Toil and Trouble||||47|1447|Legashi Cauldron
86926|Felfire Burn, Cauldron Bubble||||47|1447|Legashi Cauldron
86927|Running Firewater||||47|1447|Legashi Cauldron
87288|Soft Saber Pelts|A|||4|1438|Aldia
87295|Deflective Surface||||46|1419|Bernie Heisten
87346|Chieftain Bloodmaw||||47|1448|Gorn One Eye
87451|Memories of Rockard|H|||45
87492|Uncanny Crystal||||50|1449|Torwa Pathfinder
87494|Microcrystal Contamination
87760|Holy Diver|A|||15|1439|Gwennyth Bly'Leggonde
88756|Bring Back a Bang|A|||27|1437|Ashlan Stonesmirk
88757|Accessories of the Lost|A|||28|1437|Essene Villard
88758|Sentiments of the Lost|A|||28|1437|Essene Villard
88809|Preserving Eldarath|A|||45|1447|Commander Truesong
88812|Reclaiming Ravencrest|A|||47|1447|Commander Truesong
88813|The Head of the Serpent|A|||47|1447|Commander Truesong
88884|Highborne Tablets|A|||47|1447|Saria Fairmoon
88917|Slithering Looters|A|||47|1447|Saria Fairmoon
89001|Home on the Range|A|||45|1447|Berdun Cliffbrew
89013|Gettin' Buzzed|A|||45|1447|Berdun Cliffbrew
89015|Deadliest Catch|A|||50|1447|Berdun Cliffbrew
89037|Murloc Thieves|A|||47|1447|Saria Fairmoon
89038|A Monumental Task|A|||47|1447|Saria Fairmoon
89228|Winter Frontier Fishery|A|||45|1447|Berdun Cliffbrew
89470|Ill Tidings|A|||47||Saria's Knapsack
90647|The Staff of the Mountain||||54|2482|Ketharas
90702|Disturbed Grave|A|||54|2482|Unmarked Grave
90789|Scalebeard||MAGE||60|1447|Archmage Xylem
90813|Pay Dirt!|A|||50
90854|Leather for Inclement Weather|H|||54|2482|Zet'gan
90865|Eyes of the Watchers||||54|2482|Eluneth
91316|Making Repairs|H|PALADIN||8|1420|Jorin Croge
91317|The Tarnished|H|PALADIN||9|1420|Danitha Morr
91488|Home on the Range|H|||45|1447|Kurll
91497|Seals of the Sin'dorei|H|||44||Sin'dorei Tome of Summoning
91500|An Explosive Gambit|H|||44||Sin'dorei Tome of Summoning
91531|Revenge Exacted|H|||44|1447|Ag'tor Bloodfist
91538|Sin'dorei Tome of Summoning|H|||44||Sin'dorei Tome of Summoning
91547|Sin'dorei Tome of Summoning|H|||44|1447|Jediga
91548|Vek'zol|H|||44|1454|Zevrost
91564|Itching for a Fixing|A|||54|2482|Hnaz Blunderflame
91568|Long Walks on the Beach|H|||45|1447|Izvi Gildfizz
91569|Blue Gold|H|||45|1447|Izvi Gildfizz
91607|Pay Dirt!|H|||50
91608|Gettin' Buzzed|H|||45|1447|Kurll
91610|Winter Frontier Fishery|H|||45|1447|Kurll
91611|Deadliest Catch|H|||50|1447|Kurll
91685|Ley of the Land|H|||45|1447|Izvi Gildfizz
91698|Barkskin Breakout||||54|2482|Barkskin Matriarch
91725|Stolen Enchanting Supplies|A|||7|1429|Blixie Fitzwink
91732|Good Steel|A|||7|1429|Hagar Lowe
91733|Downstream|A|||7|1429|Ormin Pelford
91736|Applejack Still|A||r|7|1429|Applejack Still
91738|An Apple Treat|A|||7|1429|Sergeant De Vries
91740|Croaky's Head|A|||7
91741|Nibbled on Book|A
91743|Rascally Rodents|A||||1429|Brother Paxton
91746|Elmpaw's Head|A|||7
91751|Rough Wolf Pelts|A|||5|1429|Helene Peltskinner
91752|The Big Picture|A||||1429|Kelsey Fargo
91753|An Enchanting Lesson|A|||5|1429|Kitta Firewind
91754|Rub Some Dirt In It||||54|2482|Hyacinth
91755|Leaves to Ligatures||||54|2482|Hyacinth
91770|Bark Bite||||54|2482|Hyacinth
91772|Shhh! We're Hunting Kobolds|A||||1429|Tordrin Sternblade
91775|Book Return|A||||1429|Marshal Dughan
91777|Rare Books|A||||1429|Marshal Dughan
91794|Flags of Our Forebears|H|||54|2482|Kal'tinzan
91862|Lumina Windsinger|H|PALADIN||18|1421|Lumina Windsinger
91877|Demon Hunter's Hunter||||55|1447|Loramus Thalipedes
91883|Spear of the Skylord||||55|2482|Skylord Omnuron
91899|A Sealed Crate|||r
91900|A Sealed Crate|||r
91901|A Sealed Crate|||r
91902|A Sealed Crate|||r
91904|A Sealed Crate|||r
91905|A Sealed Crate|||r
91906|A Sealed Crate|||r
91907|A Sealed Crate|||r
91920|Wild Eyes|H|||10|1421|Quinn Yorick
91921|Return to Quinn (Again)|H|||10|1421|Apothecary Renferrel
91923|Celastrus the Bitter||||54|2482|Thylaen
92009|Crate Expectations||||54|1452|Nami
92011|Rubble Rummage||||54|2482|Kaylaena Springwhisper
92014|Fox Hole|A|||54|2482|Johun "Punchy" Dillas
92017|Cleansing Winds||||56|2482|Marn Euhorn
92020|Hol'anyee's Big Book of Big Lizards||||55|1449|Hol'anyee Marshal
92065|Blackmaw Reclamation||||47|1447|Gatekeeper Rageroar
92066|The Twin Bears||||47|1447|Lorekeeper Nok
92067|Feeding Time!|||r|45||Flesh-Eating Lasher
92069|Claws That Rend, Tusks that Gore||||45|1447|Ogtinc
92070|A Lost Memento||||47
92101|Lifted by Legacy||||54|2482|Veteran of the Third War
92102|Praise||||54|1441|Veteran of the Third War
92109|My First Alchemy Set|A|||10|1436|Odd Child
92110|My First Real Potion|A|||10|1436|Odd Child
92147|Highfeather Helper||||55|2482|Phoebe Highfeather
92169|Paying Back the Pact||||54|2482|Tiala Whitemane
92189|Back to the Grind|A|||54|2482|Trigg Ironhand
92317|Stolen Life||||54|2482|Marrosis
92335|Ashes of the Legion Ascent||||54|2482|Renalard
92343|Get to the Roots of It|H|||45|1456|Nara Wildmane
92344|Get to the Roots of It|A|||45|1457|Mathrengyl Bearwalker
92415|Remember That I Love You (1/2)|A|||15
92421|Light's Justice|H|||15|1458|Morbin Lightbane
92433|Now We're Cooking|A|||54|2482|Hnaz Blunderflame
92434|Blood in the Streets|H|||30|1424|Magus Wordeen Voidglare
92446|Head Scratcher|H|||54|2482|Zet'gan
92454|Welcome!
92456|A Green Sample|A|||24|1453|Shylamiir
92458|Heart of Disruption|A|||24|1421|Image of Archmage Modera
92459|Friend of the Kirin Tor|A|||24|1421|Image of Archmage Modera
92470|Foul Matriarch||||2|2521|Aetheen of the Gales
92473|Aggressive Encroachment||||3|2521|Valreaa Valewind
92479|A Scribbled Letter|A|HUNTER|||1429|Marshal McBride
92481|A Student of the Arcane|A|MAGE||2|2521|Rorian the Dayseeker
92482|The Way of the Hunter||HUNTER||2|2521|Rorian the Dayseeker
92483|At Home in the Shadows||ROGUE||2|2521|Rorian the Dayseeker
92484|Embracing the Elements|H|SHAMAN||2|2521|Rorian the Dayseeker
92485|A Student of Nature||DRUID||2|2521|Rorian the Dayseeker
92500|A Bit of the Sky||||54|2482|Skylord Omnuron
92515|The Problem With Prideclaws||||4|2521|Indari Sunseam
92519|Ward Restocking|H|||30|1417|Doctor Gregory Victor
92532|The Warrior's Path||WARRIOR||2|2521|Rorian the Dayseeker
92550|Havoc in the Highlands||||5|2521|Constable Aonda
92551|Stolen Supplies||||5|2521|Danarii Bellowveil
92579|To Valanaar|H|||6|2521|Constable Aonda
92591|Final Death|A|||57|2482|Sefira Everbright
92592|Final Death|H|||57|2482|Zet'gan
92609|Feathers in Flight|H|||54|2482|Zet'gan
92612|Aid from Moonglade||||54|2482|Ketharas
92644|Unfortunate News||||6|2521|Dead Cultist
92682|Make Yourself Useful||||5|2521|Aamelia Windfield
92683|Flutterfly Dust||||5|2521|Aamelia Windfield
92684|Ornery Ornery Galestriders||||5|2521|Aamelia Windfield
92685|The Hills Have Eyes||||5|2521|Aamelia Windfield
92701|To Valanaar|A|||6|2521|Constable Aonda
92702|Branch Out|A|||54|2482|Fenwick Togglespring
92706|WANTED: Bruuz||||15|1413|WANTED
92707|The Giant in the Den|H|||30
92741|Unwelcome Visitors|A|||8|2521|Iaadaria Bitterwind
92742|Testing the Wells|A|||9|1436|Alba Fairmoon
92743|A Conqueror's Crown||||30|1443|Warug
92744|Murloc Gills|A|||9|1436|Alba Fairmoon
92747|Moonbrook Espionage|A|||9|1436|Alba Fairmoon
92749|A Dynamite Plan|A|||9|1453|Sprite Jumpsprocket
92751|Detonation at a Distance (2/2)|A|||9|1453|Jasper Fel
92752|Explosive Consultation (2/2)|A|||9|1453|Sprite Jumpsprocket
92753|Destruction in Deadmines (1/2)|A|||9|1436|Alba Fairmoon
92754|A New Need for Shadow Protection||||30|1443|Mirda
92755|Mysterious Mysticism|A|||30|1443|Halea
92811|Economic Warfare (Magram)|||r||1443|Gorhak
92812|Economic Warfare (Gelkis)|||r||1443|Molkar
92814|I Need a Tailor||||30|1443|Molkar
92817|Leather Technique||||30|1443|Talra
92818|Big, No, MASSIVE Iron Axes||||30|1443|Grolkar
92833|Ve'han's Fall||||54|2482|Tiala Whitemane
92834|Avenged Tenfold|A|||6|2521|Elaadrin Evengale
92840|Catching Wind|A|||5|2521|Elaadrin Evengale
92844|Mountain of Bones||||35|2652|Orgrul
92847|Corrupting Tears||||35|2652|Orgrul
92850|The Missing Scholar|A|||4|2521|Fillion Flamebreeze
92858|WANTED: Ohk'zi|A|||39|1444|WANTED!
92859|Shroud of the Winter Wilds (1/2)||||55|1452|Evie Whirlbrew
92872|Dutiful Steps|A|||32|1417|Caretaker Alaric
92873|Proof of Concept||||35|2652|Orgrul
92878|Lost for Words|H|||36|1444|Blaise Montgomery
92894|Bone Raising||||35|2652|Orgrul
92909|Harvesting the Harvesters|A|||8|1436|Ozwin Ironsprocket
92910|Harvesting the Harvesters (Engineering 1/2)|A|||8
92911|Harvesting the Harvesters (Engineering 2/2)|A|||8|1436|Ozwin Ironsprocket
92959|The Dying Ancients||||55|2482|Fraxinus
92960|Siphoned Ephemeral Essence||||54|2482|Elaena Moonwhisper
93037|Outing Outcasts||||35|1443|Nerlokh
93041|Facing the Truth||||35|1443|Nerlokh
93044|A Cleansing Cry||||35|1443|Uthek the Wise
93045|Test Your Theory||||35|1443|Uthek the Wise
93062|Bone Burying||||35|1443|Nerlokh
93129|Threat of Starvation||||35|2652|Hagiak
93160|The Forest's Bounty||||8|2521|Strange Hermit
93161|The Ancient Hilt|||||2521|Ancient Hilt
93162|Head of the Obliterator||||40|1427|Head of the Obliterator
93163|Heart of the Obliterator||||40
93165|Mercy Falls on Deaf Ears||||8|2521|Vayn Moongaze
93176|My Little Friends||||25|1435|Amaryllis Webb
93196|Khan Jehn (Magram)||||35|2652|Orgrul
93197|Mending Communications||||56|2482|Sebelia
93224|Carved Centaur Totems|A|||30|1443|Captain Pentigast
93225|Carved Centaur Totems|H|||30|1443|Gurda Wildmane
93226|Buying Friendship: Magram|A|||30|1443|Captain Pentigast
93227|Buying Friendship: Gelkis|A|||30|1443|Captain Pentigast
93269|Top of the Post||||56|1452|Innkeeper Vizzie
93317|Crab Season||||4|2521|Nyalah Brightfire
93318|WANTED: Vulgara the Insatiable||||4|2521|Bounty Available: Vulgara the Insatiable!
93319|Pilfered Windstones||||4|2521|Teeri Wellwind
93404|Rot and Regret||||35|2652|Woodwyrd
93406|Unfrozen Deliveries||||56|1452|Innkeeper Vizzie
93407|A Thorn in the Paw||||57|2482|Tiala Whitemane
93422|Blackthorne Blackout||||54|2482|Rhylin Stonethorn
93430|Taking the Bait Back||||30|1435|Pelluk
93443|Lost Shipping Crate|A|||36|1434|Lost Shipping Crate
93444|Bait the Beast||||56|2482|Fayran Elthas
93450|Phantasmal Problems||||35|2652|Vindael
93459|More Al'Aketh Ears|||r|8|2521|Vayn Moongaze
93465|Notes on Draenethyst||||30|1443|Azore Aldamort
93510|Wake Memories||||54|2482|Veteran of the Third War
93546|Spectral Iron Ore||||35|2652|Vindael
93547|A Thorny Solution||||57|2482|Tiala Whitemane
93551|Praise||||54|1433|Veteran of the Third War
93552|Harvesting Windstones||||2|2521|Dalia the Collector
93567|Ends Meet||||56|2482|Veteran of the Third War
93568|Partially Digested Collar||||35
93574|Corpsefeeder's Carapace||||35
93604|Agamaggan's Blood||||35|2652|Kog'thug the Brave
93606|Not on Squealing Terms||||35|2652|Kog'thug the Brave
93609|Forlorn Necklace||||35
93644|Tattered Journal||||35
93663|Lost in Transit|H|||30|1435|Dar
93678|Abridged Notes on Draenethyst||||30|1443|Azore Aldamort
93680|Key to the City|H|||30|1424|Magus Wordeen Voidglare
93685|To Serve Kum'isha||||45|1419|Kum'isha the Collector
93686|Kum'isha's Endeavors|||r|45|1419|Kum'isha the Collector
93739|Exploring the Horde|H|||7|1454|Thrall
93747|Violence Into Verdure||||54|2482|Ketharas
93759|The Bounty of Nature||||54|2482|Ketharas
93787|Food for the Taking|H|||36|2548|Krom'rosh
93788|Borrowed Blades|H|||36|2548|Kreza Darkthorn
93825|Barkbound Blessings||||54|2482|Suma Mossmane
93827|Windswept Wards||||54|2482|Thobon Sapclaw
93830|Water of Hyjal||||54|2482|Fennar Mossmane
93831|Sweetpaw Jam||||54|2482|Osi Mistpaw
93833|Wicked Wisdom||||54|2482|Elder Pinespeaker
93834|Burrow Beetles||||54|2482|Dala Fairmaw
93862|Crate Return|||r
93925|Beads for Brerufa|||r|54|2482|Brerufa
93927|A Last Request||||5|2521|Peacekeeper Vaaniel
93948|Deliver the Signet||||6|2521|Constable Aonda
93951|A Little Beauty||||4|2521|Taleen Shimmerthread
93963|Exploring the Alliance|A|||7|1453|Highlord Bolvar Fordragon
93971|Farholde Scouting Report|H|||36
93976|The Goblin Trader|H|||36|2548|Kreza Darkthorn
94003|The Skybreaker Bulwark||WARRIOR||10|2521|Seena Skybreaker
94004|Craftsman's Writ: Elixir of Ogre's Strength|||||1416
94013|Taming the Beast||HUNTER||10|2521|Quel'ana Quickgale
94212|Craftsman's Writ: Elixir of Wisdom|||||1417
94213|Craftsman's Writ: Lesser Mana Potion|||||1440
94214|Craftsman's Writ: Shadow Protection Potion|||||1431
94215|Craftsman's Writ: Free Action Potion|||||1424
94216|Craftsman's Writ: Elixir of Lesser Agility|||||1442
94217|Craftsman's Writ: Lesser Troll's Blood Elixir|||||1434
94218|Craftsman's Writ: Elixir of Defense|||||1441
94219|Craftsman's Writ: Draught of Water Breathing|||||1437
94220|Craftsman's Writ: Pearl-Handled Dagger|||||1416
94221|Craftsman's Writ: Golden Rod|||||1417
94222|Craftsman's Writ: Iridescent Hammer|||||1440
94223|Craftsman's Writ: Silver Skeleton Key|||||1431
94224|Craftsman's Writ: Heavy Bronze Mace|||||1424
94225|Craftsman's Writ: Rough Bronze Leggings|||||1442
94226|Craftsman's Writ: Green Iron Gauntlets|||||1434
94227|Craftsman's Writ: Big Bronze Knife|||||1441
94228|Craftsman's Writ: Green Iron Boots|||||1437
94229|Craftsman's Writ: Ornate Spyglass|||||1416
94230|Craftsman's Writ: Explosive Sheep|||||1417
94231|Craftsman's Writ: Moonsight Rifle|||||1440
94232|Craftsman's Writ: Minor Recombobulator|||||1431
94233|Craftsman's Writ: Practice Lock|||||1424
94234|Craftsman's Writ: Shadow Goggles|||||1442
94235|Craftsman's Writ: Gnomish Universal Remote|||||1434
94236|Craftsman's Writ: Big Bronze Bomb|||||1441
94237|Craftsman's Writ: Crafted Solid Shot|||||1437
94238|Craftsman's Writ: Heavy Leather Ball|||||1416
94239|Craftsman's Writ: Fine Leather Pants|||||1417
94240|Craftsman's Writ: Herbalist's Gloves|||||1440
94241|Craftsman's Writ: Dark Leather Tunic|||||1431
94242|Craftsman's Writ: Pilferer's Gloves|||||1424
94243|Craftsman's Writ: Heavy Quiver|||||1442
94244|Craftsman's Writ: Dark Leather Shoulders|||||1434
94245|Craftsman's Writ: Barbaric Gloves|||||1441
94246|Craftsman's Writ: Red Whelp Gloves|||||1437
94247|Craftsman's Writ: Lesser Wizard's Robe|||||1416
94248|Craftsman's Writ: Blue Overalls|||||1417
94249|Craftsman's Writ: Azure Silk Hood|||||1440
94250|Craftsman's Writ: Small Silk Pack|||||1431
94251|Craftsman's Writ: Phoenix Pants|||||1416
94252|Craftsman's Writ: Red Woolen Boots|||||1442
94253|Craftsman's Writ: Colorful Kilt|||||1434
94254|Craftsman's Writ: Greater Adept's Robe|||||1441
94255|Craftsman's Writ: Spider Silk Slippers|||||1437
94256|Craftsman's Writ: Frost Protection Potion||||20|1418
94257|Craftsman's Writ: Lesser Invisibility Potion||||20|1443
94258|Craftsman's Writ: Lesser Stoneshield Potion||||20|1445
94259|Craftsman's Writ: Nature Protection Potion||||20|1448
94260|Craftsman's Writ: Catseye Draught||||20|1444
94261|Craftsman's Writ: Great Rage Potion||||20|1450
94262|Craftsman's Writ: Mana Potion||||20|2548
94263|Craftsman's Writ: Fire Protection Potion||||20|1427
94264|Craftsman's Writ: Shadow Oil||||20|1435
94265|Craftsman's Writ: Goblin Rocket Fuel||||20|1446
94266|Craftsman's Writ: Elixir of Agility||||20|1425
94267|Craftsman's Writ: Wildvine Potion||||20|1449
94268|Craftsman's Writ: Steel Plate Helm||||20|1418
94269|Craftsman's Writ: Inlaid Mithril Cylinder||||20|1443
94270|Craftsman's Writ: Steel Weapon Chain||||20|1445
94271|Craftsman's Writ: Ornate Mithril Shoulders||||20|1448
94272|Craftsman's Writ: Blue Glittering Axe||||20|1444
94273|Craftsman's Writ: Moonsteel Broadsword||||20|1450
94274|Craftsman's Writ: Golden Scale Coif||||20|2548
94275|Craftsman's Writ: Solid Sharpening Stone||||20|1427
94276|Craftsman's Writ: Wicked Mithril Blade||||20|1435
94277|Craftsman's Writ: Truesilver Rod||||20|1446
94278|Craftsman's Writ: Golden Scale Gauntlets||||20|1425
94279|Craftsman's Writ: Heavy Mithril Axe||||20|1449
94280|Craftsman's Writ: Mechanical Dragonling||||20|1418
94281|Craftsman's Writ: Advanced Target Dummy||||20|1443
94282|Craftsman's Writ: Craftsman's Monocle||||20|1445
94283|Craftsman's Writ: Goblin Land Mine||||20|1448
94284|Craftsman's Writ: Catseye Ultra Goggles||||20|1444
94285|Craftsman's Writ: Unstable Trigger||||20|1450
94286|Craftsman's Writ: Flash Bomb||||20|2548
94287|Craftsman's Writ: Fire Goggles||||20|1427
94288|Craftsman's Writ: Mithril Frag Bomb||||20|1435
94289|Craftsman's Writ: Gyromatic Micro-Adjuster||||20|1446
94290|Craftsman's Writ: Mechanical Repair Kit||||20|1425
94291|Craftsman's Writ: Dark Iron Bomb||||20|1449
94292|Craftsman's Writ: Comfortable Leather Hat||||20|1418
94293|Craftsman's Writ: Guardian Cloak||||20|1443
94294|Craftsman's Writ: Dusky Bracers||||20|1445
94295|Craftsman's Writ: Wild Leather Helmet||||20|1448
94296|Craftsman's Writ: Wild Leather Shoulders||||20|1444
94297|Craftsman's Writ: Quickdraw Quiver||||20|1450
94298|Craftsman's Writ: Swift Boots||||20|2548
94299|Craftsman's Writ: Nightscape Shoulders||||20|1427
94300|Craftsman's Writ: Big Voodoo Mask||||20|1435
94301|Craftsman's Writ: Big Voodoo Robe||||20|1446
94302|Craftsman's Writ: Turtle Scale Breastplate||||20|1425
94303|Craftsman's Writ: Thick Leather Ammo Pouch||||20|1449
94304|Craftsman's Writ: Mageweave Bag||||20|1418
94305|Craftsman's Writ: Shadoweave Gloves||||20|1443
94306|Craftsman's Writ: Crimson Silk Robe||||20|1445
94307|Craftsman's Writ: Shadoweave Robe||||20|1448
94308|Craftsman's Writ: Enchanted Mageweave Pouch||||20|1448
94309|Craftsman's Writ: Star Belt||||20|1450
94310|Craftsman's Writ: Black Mageweave Vest||||20|2548
94311|Craftsman's Writ: Red Mageweave Pants||||20|1427
94312|Craftsman's Writ: Orange Martial Shirt||||20|1435
94313|Craftsman's Writ: White Bandit Mask||||20|1446
94314|Craftsman's Writ: Cindercloth Robe||||20|1425
94315|Craftsman's Writ: Earthen Silk Belt||||20|1449
94316|Craftsman's Writ: Potion of Demonslaying||||35|1447
94317|Craftsman's Writ: Dreamless Sleep Potion||||35|1419
94318|Craftsman's Writ: Greater Fire Protection Potion||||35|1428
94319|Craftsman's Writ: Draught of Detect Demon||||35|1430
94320|Craftsman's Writ: Gift of Arthas||||35|1423
94321|Craftsman's Writ: Flask of Chromatic Resistance||||35
94322|Craftsman's Writ: Limited Invulnerability Potion||||35|1451
94323|Craftsman's Writ: Major Rejuvenation Potion||||35|1422
94324|Craftsman's Writ: Distilled Firewater||||35|1452
94325|Craftsman's Writ: Radiant Circlet||||35|1447
94326|Craftsman's Writ: Radiant Belt||||35|1419
94327|Craftsman's Writ: Orcish War Leggings||||35|1428
94328|Craftsman's Writ: Mithril Spurs||||35|1430
94329|Craftsman's Writ: Imperial Plate Chest||||35
94330|Craftsman's Writ: Darkrune Gauntlets||||35
94331|Craftsman's Writ: Huge Thorium Battleaxe||||35
94332|Craftsman's Writ: Arcanite Skeleton Key||||35
94333|Craftsman's Writ: Ebon Shiv||||35|1452
94334|Craftsman's Writ: Masterwork Target Dummy||||35|1447
94335|Craftsman's Writ: Green Lens||||35|1419
94336|Craftsman's Writ: Lifelike Mechanical Toad||||35|1428
94337|Craftsman's Writ: Gnomish Alarm-O-Bot||||35|1430
94338|Craftsman's Writ: Goblin Jumper Cables XL||||35|1423
94339|Craftsman's Writ: Field Repair Bot 74A||||35|2482
94340|Craftsman's Writ: Truesilver Transformer||||35|1451
94341|Craftsman's Writ: Sniper Scope||||35|1422
94342|Craftsman's Writ: Tranquil Mechanical Yeti||||35
94343|Craftsman's Writ: Wicked Leather Pants||||35
94344|Craftsman's Writ: Gordok Ogre Suit||||35
94345|Craftsman's Writ: Volcanic Breastplate||||35
94346|Craftsman's Writ: Runic Leather Headband||||35|1430
94347|Craftsman's Writ: Wicked Leather Bracers||||35|1423
94348|Craftsman's Writ: Chimeric Vest||||35|1452
94349|Craftsman's Writ: Heavy Scorpid Helm||||35
94350|Craftsman's Writ: Runic Leather Bracers||||35|1422
94351|Craftsman's Writ: Frostsaber Boots||||35|1452
94352|Craftsman's Writ: Wizardweave Turban||||35|1447
94353|Craftsman's Writ: Runecloth Bag||||35|1419
94354|Craftsman's Writ: Runecloth Boots||||35|1428
94355|Craftsman's Writ: Tuxedo Jacket||||35|1430
94356|Craftsman's Writ: Felcloth Boots||||35|1423
94357|Craftsman's Writ: Cenarion Herb Bag||||35
94358|Craftsman's Writ: Shadoweave Mask||||35|1451
94359|Craftsman's Writ: Ghostweave Vest||||35|1422
94360|Craftsman's Writ: Soul Pouch||||35|1452
94373|Call of Earth (1/3)|A|SHAMAN||4|1426|Teo Hammerstorm
94374|Call of Earth (2/3)|A|SHAMAN||4|1426|Teo Hammerstorm
94375|Call of Earth (3/3)|A|SHAMAN||4|1426|Minor Manifestation of Earth
94399|Ravasaur Provisions|H||r|58|1449|Mor'vek
94434|A Lesson in Divinity|H|PALADIN||12|1458|Tanis Alderwood
94440|A Lesson in Divinity|H|PALADIN||12|1420|Deathguard Falgan
94465|Call of Fire|A|SHAMAN||10|1426|Bruegs Kindleborn
94466|Call of Fire|A|SHAMAN||10|1432|Braldir Ashmantle
94467|Call of Fire|A|SHAMAN||10|1432|Braldir Ashmantle
94468|Call of Fire|A|SHAMAN||10|1432|Brazier of the Dormant Flame
94472|Earth Sapta|A|SHAMAN|r|4|1426|Teo Hammerstorm
94473|Fire Sapta|A|SHAMAN|r|10|1432|Braldir Ashmantle
94479|One Person's Trash||||54|2482|Loose Cog
94480|A Gift From Our Enemies|H|||36|2548|Krom'rosh
94481|A Serving of Strength|H|||36|2548|Gorg
94485|Tears of the Lady||||8|2521|Elegael Thornpaw
94486|Feathers for Binding||||8|2521|Elegael Thornpaw
94487|Unwanted and Unworthy||||8|2521|Elegael Thornpaw
94488|The Ties That Bind||||8|2521|Elegael Thornpaw
94490|Ripped Missive||||9|2521
94491|The Fate of the Den||||8|2521|Elegael Thornpaw
94497|Call of Water|A|SHAMAN||20|1437|Hervdana Saegrund
94499|Call of Water|A|SHAMAN||20|1437|Hervdana Saegrund
94500|Call of Water|A|SHAMAN||20|1437|Hervdana Saegrund
94501|Call of Water|A|SHAMAN||20|1437|Hervdana Saegrund
94502|Call of Water|A|SHAMAN||20|1432|Norric Lochthane
94505|Call of Water|A|SHAMAN||20|1421|Minor Manifestation of Water
94533|Snargl's Snout|H|||36|2548|Neza Bloodsnout
94535|Bristle Hills Bandits|H|||36|2548|Kreza Darkthorn
94615|Foal Play|A|||36|2548|Benjy Wheeler
94617|Coyote Huntin'|A|||36|2548|Benjy Wheeler
94618|Wheeler's Fleeing Steeds|A|||36|2548|Benjy Wheeler
94679|Snargl's Snout|A|||36|2548|Cedric Dalton
94680|Twilight Missives|H|||36|2548|Tran'gul
94734|A Boar's Delight|H|||36|2548|Gobam
94737|A Treat for a Friend|H|||36|2548|Gobam
94748|Break Their Chains|H|||38|2548|Da'grosh
94768|Bring Me His Head|H|||38|2548|Da'grosh
94792|Taming the Beast (1/3)|A|HUNTER||10|1429|Josephine Carson
94829|What We Lost|A|||36|2548|Farmer Elbrim
94832|Belle's Ring|A|||54|2482|Sefira Everbright
94841|Lost Shipping Crate|A|||36|1443|Lost Shipping Crate
94842|Unsavory Plant Food|A|||36|2548|Halligan Turner
94843|From Seed to Sprout|A|||36|2548|Halligan Turner
94858|All That's Left|A|||36|2548|Farmer Elbrim
94863|Taming the Beast (2/3)|A|HUNTER||10|1429|Josephine Carson
94864|Taming the Beast (3/3)|A|HUNTER||10|1429|Josephine Carson
94872|Buying Friendship: Magram|H|||30|1443|Gurda Wildmane
94873|Buying Friendship: Gelkis|H|||30|1443|Gurda Wildmane
94879|Scraps of Knowledge|A|||36|2548|Ashe Amberhall
94881|Curious Trinkets|A|||36|2548|Ashe Amberhall
94884|An Unsettling Discovery|A|||36|2548|Apprentice Claire
94885|Field Marshal's Log|A|||36
94887|Saving Marshal Ryan|A|||36|2548|Demar Brant
94888|No Soldier Left Behind|A|||38|2548|Sergeant Riftan
94890|Bring Me His Head|A|||38|2548|Sergeant Riftan
94891|News to Farholde|A|||38|2548|Sergeant Riftan
94892|Dying Wish|A|||36|2548|Marshal Ryan
94893|Delivering Closure|A|||36|2548|Demar Brant
94894|The Twilight Threat|A|||38|2548|Demar Brant
94895|Lost Shipping Crate|H|||36|1443|Lost Shipping Crate
94896|Aid For The Refugees||||8|2521|Ealaane Nimbuswalker
94897|The Fate of a Loved One||||8|2521|Ealaane Nimbuswalker
94907|A Small Favor|A|||36|2548|Ashe Amberhall
94923|Hats Off|A|||36|2548|Robbie Holmsby
94925|A Fur Trade|A|||36|2548|Watcher Cornelius
94926|Drop the Hammer|A|||38
94928|A Few Furs for Friz|A|||36|2548|Watcher Cornelius
94929|Deliver the Second Shipment|A|||36|1435|Watcher Biggs
94930|Lost Shipping Crate|H|||36|1441|Lost Shipping Crate
94931|Stolen Saws|A|||36|2548|Halligan Turner
94961|Biting the Hand (1/2)||||36|2548|Fuzzle
94968|Eye of Mugg|H|||40|2548|Krom'rosh
94972|Tome of Twilight|H|||39|2548|Tran'gul
94973|Krol'dok Moulding|H|||38
94974|Key Ingredients|H|||38|2548|Kreza Darkthorn
94975|A Token of Vengeance|H|||38|2548|Da'grosh
94978|Taming the Beast||HUNTER||10|2521|Quel'ana Quickgale
94979|Taming the Beast||HUNTER||10|2521|Quel'ana Quickgale
94980|Krol'dok Moulding|A|||38
94981|Key Ingredients|A|||38|2548|Alphonse Dumas
94982|Eye of Mugg|A|||40|2548|Demar Brant
94983|Twilight Mementos|A|||38|2548|Sergeant Riftan
94984|Tome of Twilight|A|||39|2548|Ashe Amberhall
94997|Lingering Essence|A|||38|2548|Sergeant Riftan
94998|Curios of Curiosity|A|||38|2548|Ashe Amberhall
94999|Eyes for the Watchman|A|||36|2548|Eleanor Holmsby
95006|Stolen Power||||54|1450|Orokai
95027|Feathers in Flight|A|||54|2482|Hnaz Blunderflame
95036|A Moon-Kissed Blade|H|PALADIN||20|1421|Lumina Windsinger
95041|Data Hoaders|A|||7|1455|Jemma Quikswitch
95042|Seeking the Kor Gem|H|PALADIN|r|20|1440|Ulric Frostveil
95059|Frazzlespark's Crate|A|||36|2548|Friz Frazzlespark
95062|Frazzlespark's Crate|H|||36|2548|Friz Frazzlespark
95065|Fishin' Time|A|||7|1453|Gilbert Gray
95066|The Rog'mar Situation|A|||36|2548|Watcher Cornelius
95107|Deeproar Down||||54|2482|Elder Mistpaw
95111|An Underrated Talent|H|PALADIN||20|1421|Trevan Rol
95120|WANTED: Old Rot-Chum||||36|2548|WANTED!
95121|A Taste of the Sea||||36|2548|Fimbo Greasemitz
95123|A Blast Ye Scurvy Dogs!||||38|2548|Wharfmaster Whizzbuzz
95124|Admiral Lamora||||38|2548|Wharfmaster Whizzbuzz
95126|The Moonsilver Blade|H|PALADIN||20|1424|Ott
95140|Old Fire-Eye|H|PALADIN||20|1421|Lumina Windsinger
95144|Overseas Delivery||||36|1446|Innkeeper Fizzgrimble
95147|The Lost Scout|A|||36|2548|Scout Bolain
95148|Southern Watch Gnoll Report|A|||36|2548|Cedric Dalton
95156|Stuff 'Em and Stick 'Em|A|||36|2548|Ember Bladewhisper
95161|Remember That I Love You (2/2)|A|||15|1453|Orphan Matron Nightingale
95162|Paletusk Harvesting|H|||38|2548|Na'zok
95163|Drive Them Back|H|||38|2548|Na'zok
95165|See Ya, Scallywags!||||38|2548|Wharfmaster Whizzbuzz
95181|Twilight Scouting Report|H|||36
95183|Step One: Rock|H|||38|2548|Hamur
95184|The Sharpest of Blades|A|||36|2548|Ember Bladewhisper
95189|Crest of Lordaeron|A|||15
95195|Bloodied Insignia|A|||16
95198|The Return of the King?|A|||48|1445|Sully McCleary
95204|Crest of Lordaeron|H|||15
95212|Never Saddle on Quality|A|||7|1426|Rudra Amberstill
95213|Stolen Blasting Powder (1/2)|A|||7
95214|Stolen Blasting Powder (2/2)|A|||7|1426|Quarrymaster Thesten
95216|The New Plague|H|||16|1458|Theodore Griffs
95217|The Quarry's Smith|A|WARRIOR+PALADIN+SHAMAN||7|1426|Frast Dokner
95219|From Port to Port|A|||40|2548|Friz Frazzlespark
95250|Abominable Creatures|A|||16||Captain Truman
95254|WANTED: Trapclaw||||36|2548|WANTED!
95261|It Takes Guts||||38|2548|Argo Brinewhistle
95267|The Monster Surfaces||||38|2548|Argo Brinewhistle
95273|Water of Hyjal||||54|2482|Fennar Mossmane
95278|It Is Time, Brother...|H|||38|2548|Da'grosh
95288|Smuggler's Paradise||||38|2548|Friz Frazzlespark
95293|Smuggler's Special||||38|2548|Friz Frazzlespark
95296|Shipping and Handling (1/2)||||36|2548|Friz Frazzlespark
95314|That Shadowvale Green Elixir|H|||7|1420|Carolai Anise
95315|The Riverglades Report|A|||36|1417|Captain Nials
95316|The Experimental Method||||54|2482|Curious Crow
95317|Notation, Notation, Notation||||54|2482|Curious Crow
95319|Crystalline Collection||||54|2482|Felflick
95326|The Big Payback||||36|1434|Venture Co. Ledger
95327|All's Well That Ends Well||||36|1434|Caravaneer Ruzzgot
95328|Whispering Horror Residue|H|||7|1420
95330|Love Thy Neighbor|A|||36|2548|Cassandra Wheeler
95378|The Hydra's Head||||54|2482|Felflick
95379|A Revenge So Sweet||||54|2482|Felflick
95380|A Prolific Source||||54|2482|Curious Crow
95383|Shipping and Handling (2/2)||||36|1446|Wharfmaster Steamfizzle
95384|Partial Mystical Notes||||32
95385|Torn Mystical Scroll||||35
95418|Spread the Word|H|||36|2548|Clubtoe
95420|Land of Giants|H|||36|2548|Tran'gul
95425|Unworthy Champion|H|||36|2548|Clugfist
95426|Rog'mar Supplies|A|||36|2548|Watcher Cornelius
95427|Twilight No More!|H|||36|2548|Clubtoe
95433|Death to the Executioner|H|||36|2548|Crag'rog
95472|Consolation Prize||||36|1446|Tazzik
95494|Bruised Pride and Lion Hides|H|||14|1413|Vrang Wildgore
95495|The Hermit Tanner|H|||14|1413|Vrang Wildgore
95507|Vrang's Game|H|||14|1413|Vrang Wildgore
95534|Strahnbrad Mystery||||25|1416
95555|Corrupted Nature||||40
95561|Apple of My Eye|A|||36|2548|Tessa Dawnbright
95562|Cut Off the Heads|A|||36|2548|Apprentice Claire
95568|Seeds for a New Season||||54|2482|Ketharas
95569|Hope for Hatchlings||||54|2482|Ketharas
95599|The Old Key||||35
95611|Rites of Respect||||54|2482|Ketharas
95613|Keeping the Light On|A|||36|2548|Sister Rowland
95615|In Memoriam|A|||36|2548|Sister Rowland
95621|Trouble in the Valley|H|||14|1413|Walton
95642|Abominable Magics|A|||36|2548|Apprentice Claire
95646|Horrors in the Highland|A|||24|1437|Rethiel the Greenwarden
95664|Elder Knowledge|H|||24
95682|Open the Maw|H|||24|1437|Deathstalker Agent
95697|Changing Tastes|H|||24|1454|Borstan
95748|The Gurubashi Legends of Old|H|||30|1434|Kin'weelay
95769|Threading a Solution|H|||54|2482|Kal'tinzan
95771|A Taste of Darkness|A|PALADIN||6|1431|Ada Gelhardt
95773|Enemies in the Water|H|||30|1434|Commander Aggro'gosh
95774|Her Name Is Olgra|H|||14|1413|Mankrik
95775|The Drowned City|H|||30|1434|Kin'weelay
95786|An Acquaintance in Southshore|A|||30|1434|Brother Nimetz
95787|Take Two With Water|A|||30|1424|Loremaster Dibbs
95788|Magics of the Drowned City|A|||30|1424|Loremaster Dibbs
95789|Shady Saltseers||||34|1434|Krazek
95790|Digestible Research|A|||55
95798|The Web of Magic|A|||30|1424|Loremaster Dibbs
95803|A Token of Good Faith|H|PALADIN||9|1420|Danitha Morr
95805|Grace of An'she and Mu'sha|H||||1412|Seer Graytongue
95809|Heartwoven|A|||24||Ardin Grassman
95810|Lost Relic Carry|A|||24
95816|Sign Me Up!|A||||1433|Elaine Compton
95818|A Quick Craft|A||||1455|Rotgath Stonebeard
95819|Sign Me Up!|H||||1413|Jornah
95821|A Quick Craft|H||||1454|Karolek
95882|WANTED: Scoutmaster Vargas|H|||38|2548|Wanted
95883|The Tortured Soul|H|||20|1421|Offering Stone
95884|The Offering Stone|H|||20|1421
95885|The Offering of Blood|H|||20|1421|Offering Stone
95912|WANTED: Blademaster Kaijo|A|||38|2548|Wanted
95913|Fit for a Princess|A|||36|2548|Tessa Dawnbright
95925|Mapping the Way Forward|A|||55|1455|Curator Thorius
95926|The Dark Crystal|H|||55|1458|Master Apothecary Faranell
95928|Crystalline Elements|H|||55|1412|Mayena Earthseeker
95934|Proof of Profit||||36|2548|Gelinda Coppergleam
95935|Hail the Dragonslayer|A|||36
95936|Hail the Dragonslayer|H|||36
95943|Foreman's Plight|A|||36|2548|Bertrand Ironbrow
95951|Fetch 'n' Fletch|H|||36|2548|Tan'jani
95955|Stick 'Em|H|||36|2548|Tan'jani
95957|Drink Up!|A|||36|2548|Innkeeper Zizplink
95975|Her World|A|||36|2548|Gray Dawnbright
95982|Not My Circus||||36|2548|Jasper Geartoggle
95983|A Feast for Buzzards|A|||36|2548|Picked Carcass
95984|Song of the Strider|A|||36|2548|Watcher Cornelius
95986|King of the Wild Plains|A|||36|2548|Watcher Cornelius
95988|Goes Down Smooth|A|||36|2548|Innkeeper Zizplink
95991|WANTED: Ghostmaw|A|||38|2548|WANTED!
95992|WANTED: Ghostmaw|H|||38|2548|WANTED!
95999|Wanted: Insinerator Gar'im|A|||16|1433|Wanted: Incinerator Gar'im
96003|Drawing Down the Malevolent||||54|2482|Elaena Moonwhisper
96009|High Stakes|A|||36|2548|Bertrand Ironbrow
96010|Fragments of the Pylons||||35|2652|Mordent Evenshade
96016|The Tempest's Weapons|A|SHAMAN||30|1417|Veyric Thunderhame
96018|Powering the Pylons||||35|2652|Mordent Evenshade
96026|Step Two: More Rock|H|||38|2548|Hamur
96027|Might Over Magic|H|||38
96060|Tempered Expectations||||35|2652|Vindael
96063|Gaseous Gold||||36|2548|Sleebo Fizzlespout
96075|In Demand - Blackrock Legal Records|||r|60|1434|Pix Xizzix
96076|In Demand - Ancient Elven Curiosities|||r|60|1434|Pix Xizzix
96077|Belle's Ring|A|||54|2482|Daythor Brellan
96081|Wound Dressings|A|||36|2548|Brother Lowley
96082|Doctor's Orderly|A|||36|2548|Brother Lowley
96084|Something's in the Water|A|||36|2548|Sister Rowland
96087|In Demand - Plague Records|||r|60|1434|Pix Xizzix
96088|In Demand - Titan Relics|||r|60|1434|Pix Xizzix
96103|A Feast for Buzzards|H|||36|2548|Picked Carcass
96104|Song of the Strider|H|||36|2548|Neza Bloodsnout
96105|King of the Wild Plains|H|||36|2548|Neza Bloodsnout
96107|Feathers for Fletching|H|||36|2548|Neza Bloodsnout
96108|Poison Tips|H|||36|2548|Neza Bloodsnout
96109|A Hunter's Quiver|H|||36|2548|Neza Bloodsnout
96126|An Ogre's Captive|A|||38|2548|Dunston Willis
96130|Chakuyak|H|||5|1412|Yaw Sharpmane
96131|An Oldstone But An Old Friend||||54|2482|Curious Crow
96135|Heed My Call|A|SHAMAN||30|1417|Veyric Thunderhame
96137|Ira's Dagger|A|||18|1431|Sirra Von'Indi
96138|Merrick's Bow|A|||18|1431|Sirra Von'Indi
96139|The Valor Family (1/2)|A|||18|1431|Sirra Von'Indi
96222|Khan Hratha (Umarak)||||35|1443|Umarak
96241|Talkin' bout Toxins, Mon|H|||23|1412|Mazu'kon
96246|Blackmaw Pouches|||r|55|1447|Ekkal
96252|Tarnished Treasures||||55|2482|Phoebe Highfeather
96260|Stronger than Steel|H|||23|1412|Yorn Grimtotem
96262|Prickly Pinecones||||54|2482|Curious Crow
96264|Elemental Aid|A|SHAMAN||30|1417|Veyric Thunderhame
96265|Secret of the Barrow Deeps (1/2)||||60
96266|Secret of the Barrow Deeps (2/2)|A|||60|1452|Thera Duskwhisper
96294|A Darker Truth|H|||23|1412|Muln Earthfury
96301|Power Wash||||54|2482|Marn Euhorn
96302|Arch Absolution||||56|2482|Marn Euhorn
96303|Memory Mist||||54|2482|Thisalee Crow
96321|The Dying God||||54|2482|Velician
96332|A Little Payback|H|||48|1445|Sergeant Ulka
96334|Blood Red Bandanas|H|||48|1445|Sergeant Ulka
96335|The Man in the Iron Chains||||48
96337|More Valuable Than Gold||||48
96376|State Secrets|H|||48|1454|Nazgrel
96377|State Secrets|A|||48|1453|Renzik "The Shiv"
96379|State Secrets||||48|1434|Rix Xizzix
96381|A Bit of Wet Work|A|||48|1445|Sully McCleary
96391|Underground Map|A|||9|1426
96393|Old Ironforge Incursion|A|||9|1426|Earthseer Farsen
96403|Important Heirlooms||||10|1455|Thom Filch
96435|A Fitting End||||54|2482|Felflick
96529|A Shaw Deal|A|||54|2482|Johun "Punchy" Dillas
96550|Battle Recall||||54|2482|Embroidered Scabbard
96558|Soldier's Solace||||56|2482|Veteran of the Third War
96561|Last Wishes||||56|2482|Broken Fishing Basket
96601|CLUCK! CLUCK!|||r|54|2482|Wild Chicken
96602|More Unstable Magic|A||r|48|1416|Archmage Celindra
96603|Unstable Magic|A|||48|1416|Archmage Celindra
96609|A Taste of Home|A|||44|1416|Arille Azuregaze
96616|Herbs for the Bruised and Weary|H|||54|2482|Ortak Lomgok
96628|The Adventurer|A|||4|1426|Mountaineer Thalos
96630|The Adventurer|A|||4|1438|Lost Journal
96652|The Adventurer|H|||4|1411|Lost Journal
96659|The Adventurer|H|||4|1412|Chief Hawkwind
96676|Unsealing Blackthorne Pact|A|||54|1453|Master Mathias Shaw
96770|The Witch Doctor's Head|A|||39|1416|Archmage Lan'dalock
96772|The Dragon's Journal|A|||46|1416|Archmage Lan'dalock
96773|The Coldbringer's Eye|A|||34|1416|Archmage Lan'dalock
96774|Ancient Gurubashi Idol|H|||30|1412|Mazu'kon
96775|Zum'rah's Head|H|||42|1412|Mazu'kon
96776|An'she's Radiance|H|||43|1412|Olana Brighthoof
96781|What's the Big Idea?||ROGUE||24|1416|Myrokos Silentform
96782|Covert Extraction||ROGUE||24|1416|Myrokos Silentform
96784|Master of Disguise||ROGUE||24|1417|Syndicate Footlocker
96785|Ain't No Telling||ROGUE||24|1417|Anastasia Miller
96786|The Syndicate Sting||ROGUE||24|1417|Anastasia Miller
96796|Woods Workshop||||54|2482|Ketharas
96800|Past Due|A|||30|1416|Magus Olvek
96822|For Honor|H|||3|1411|Turroc
96825|This Fruit Could Bite Back|H|||3|1411|Cook Torka
96873|A Pain in the Neck|H|||5|1411|Pa'zula
96874|This Is Spinal Axe|H|||6|1454|Ug'thok
96875|Beasts of Thunder Ridge|H|||6|1454|Kamari
96876|Ukor's Lost Pack|H|||5
96877|Halikor's Hoof|H|||6|1411
96898|Remnants of War|H|||10|1420|Hadric Harlson
96957|Bone Sweet Bone||||54|2482|Marrosis
96971|To Outfox a Demon||||54|2482|Renalard
96979|Sacred Refreshment||||56|2482|Galvinquam Leafsyre
96984|Heart of Disruption|H|||24|1421|Image of Archmage Modera
96987|Opportunistic Education|H|||24||Rexxie Copperclutch
96988|Source of Power|H|||24|1458|Doctor Martin Felben
96991|Trail Assist||||56|2482|Galvinquam Leafsyre
96992|Resupply|A|||54|2482|Johun "Punchy" Dillas
96998|Tribal Colors|H|||54|2482|Troll Remains
96999|Wrap Return|H|||54|2482|Zet'gan
97001|Sawyer's Legacy|H|||54|2482|Old Wardrobe
97003|Chol'aruk the Ravener|H|||15|1413|Gur'ak
97005|Chol'aruk the Ravener|A|||15|1413|Bainham
97006|Notarized Claim|H|||54|1458|Abigail Sawyer
97007|Wood Remains|H|||54|1458|Royal Overseer Bauhaus
97009|Maerion's Misery||||56|2482|Maerion Thaelemaches
97010|Blind Vengeance||||56|2482|Maerion Thaelemaches
97047|The Cook in the Cage||||30|1434|Wendel Mathers
97049|Essence of Seeping Slimes|H|||55|1458|Chemist Fuely
97065|Tip the Scales - Keefer's Angelfish|||||1434|"Flipfin"
97066|Tip the Scales - Brownell's Blue Striped Racer|||||1434|"Flipfin"
97067|Tip the Scales - Dezian Queenfish|||||1434|"Flipfin"
97119|Now We're Cooking|H|||54|2482|Ortak Lomgok
97130|Ancient Gurubashi Secrets|A|||34|1416|Archmage Timear
97168|Material Assistance|A|SHAMAN||58|1455|Eldrun Stormbreaker
97169|The Darkreaver Menace|A|SHAMAN||58|1455|Eldrun Stormbreaker
97173|Blackmaw Magic|A|||52|1416|Archmage Timear
97176|Exorcising Terrordale|H|PALADIN||60|1420|Danitha Morr
97177|Acts of Mercy|H|PALADIN||60|1454|Zayus
97179|Collection of Goods|H|PALADIN||60|1424|Ott
97180|Ott's Finest Work|H|PALADIN||60|1424|Ott
97182|An Offering of Vengeance|H|PALADIN||60|1420|Danitha Morr
97183|Blessed Arcanite Barding|H|PALADIN||60||Ancient Equine Spirit
97184|The Divination Scryer|H|PALADIN||60|1420|Danitha Morr
97185|Justice and Retribution|H|PALADIN||60|1420|Danitha Morr
97186|Manna-Enriched Horse Feed|H|PALADIN|||1423|Nathanos Blightcaller
97196|The Coldbringer's Eye|H|||34|1412|Sutara Plainstalker
97197|Fragment of the Firelands|H|||46|1412|Alaana Stormwalker
97198|Blackmaw Magic|H|||52|1412|Muln Earthfury
97220|Philmor's Favor|A|||9|1453|Manifest Clerk Philmor
97222|Gatehouse Goods|A|||9|1453|Elaine Trias
97223|Bloodtalon Matriarch|H|||5|1411|Xar'Ti
97225|Forgotten Loa Idols|H|||4|1411|Master Vornal
97234|Reading Room|A|||13|1453|Roy Lewells
97235|A Ring of Gems||||60|1452|Nelanna Keeneye
97236|Fang of Githyiss|A||||1438
97237|Shelf Picked|A|||13|1453|Donyal Tovald
97242|Yelmak's Medley|H|||9|1454|Kor'geld
97249|Favorite Food|H|||5|1454|Borstan
97253|Parts and Pieces||||9|1413|Wrenix the Wretched
97257|Call of Fire|H|SHAMAN||10|2521|Olariaan Swiftburn
97263|Your Package Has Arrived|A||||1455|Misplaced Packages
97267|Unsullied Owl Statuette||||60
97275|Whuut's the Rush|H|||9|1454|Yelmak
97277|Grund and Gozwin|A|||4|1426|Grund Drokda
97279|Wayward Weapons|H||||1411|Gornek
97281|A Simmering Storm||||7
97282|Stormy Potential||||7|1411|Rezlak
97287|Shrewd Negotiations|H|||24|1424|Magus Wordeen Voidglare
97288|Unending Torment (1/5)|H|||16
97289|Unending Torment (2/5)|H|||16|1458|Master Apothecary Faranell
97291|Unending Torment (4/5)|H|||16|1458|Master Apothecary Faranell
97326|Rocks to Rests|H|||5|1454|Thra
97327|Blackmaw Pouches||||55|1447|Ekkal
97328|Anything of Value||||30|1434|Thoroughly Scavenged Supplies
97329|Where's the Key?||||30|1434|Zimmix Sputterspark
97332|Twice Misplaced Trust||||36|1434|Wharfmaster Lozgil
97378|Mirrorscale|H|||45|1456|Melor Stonehoof
97404|Too Bad to Bear|H|||55|1452|Sarna Brownhorn
97411|An Earnest Proposition|H|||58|1454|Mokvar
97413|Anthion's Parting Words|H|||58|1454|Mokvar
97420|Reduce, Reuse, Reconcile|A|||31|1434|Gnaz Blunderflame
97447|An Earnest Proposition|A|||58|1455|Deliana
97449|Anthion's Parting Words|A|||58|1455|Deliana
97485|Traditions of the Bluff|H|||3|1456|Eylah Sunhorn
97490|Halt the Hail||||56|1452|Umaron Stragarelm
97530|Dunemaul Dues||||40|1446|Security Chief Bilgewhizzle
97534|Gritty Business||||40|1446|Quinn
97536|Gnomish Garbage|A|||40|1446|Jhordy Lapforge
97538|Pigments for Paints|H|||20|1456|Tah Winterhoof
97539|Silky Sutures|H|||30|1417|Doctor Gregory Victor
97558|Hides for the Forsaken|H|||6|1420|Shelene Rhobart
97583|WRIGGLE.|H||r||1458|Excitable Slime
97617|Safety Checks|A|||35|1418|Dorgaron
97663|Supplies and Studies|H|||34|1418|Mus'hale
97821|Mirage Mirror||||37
97883|End of the Dark Horde (2/2)|A|||60|1453|Master Mathias Shaw
97884|Armory of Sunnyglade|H|||36|1458|Mirelle Tremayne
97891|Prompt Potion Runner|H|||9|1458|Alessandro Luca
97914|Expanding Horizons|A|||13|1439|Thundris Windweaver
97926|Making Do|A|||13|1453|Baros Alexston
97977|Nature's Call|A||||1438|Tarindrella
97985|Thundering Hearts|H|||25|1458|Calder Gray
98025|WANTED: Jai'vhanel|A|||15|1439|WANTED: Murkdeep!
98027|Gleaming Crescent Necklace|A|||22|1440|Gleaming Crescent Pendant
98028|Baron Marinous|A|||17|1439
98042|It's All Fun and Games Until...|A|||12|1439|Twilight Tome
98046|Crown of the Earth (1/2)|A||||1457|Arch Druid Fandral Staghelm
98059|Hillsbrad's Hoard|A|||23|1424|Captain McManus
98065|Crown of the Earth (2/2)|A||||1457|Lariia
98067|Eyes of the Sentinels|A||||1457|Sentinel Dalia Sunblade
98069|Stolen Freewind Supplies|H|||25|1441|Jandia
98071|Brewer's Trade|A|||23|1424|Brewmeister Bilger
98072|Crocs of the Sky|A|||19|1437|James Halloran
98094|Scout Support|H|||19|1424|High Executor Darthalia
98095|Valuable Vantages|H|||19|1424|Deathstalker Masoj
98155|Pristine Pesterhide Pelts|A|||24|1444|Kristy Grant
98156|Packaged Pristine Pelts|A|||27|1444|Kristy Grant
98189|Return the Statuette (2/2)|A|||20|1437|Karl Boran
98190|A Friend of the Family (1/2)|A|||20|1437|Captain Stoutfist
98191|A Friend of the Family (2/2)|A|||20|1453|Highlord Bolvar Fordragon
98192|Skin Careful, Skin Sharp|H|||38|1445|Krak
98197|Spoils of War|A|||18|1437|Valstag Ironjaw
98203|Witch Doctor Ti'ik|H|||45|1425|Qujo
98208|Bloom of the Heavens (1/2)|A|||22|1437|Sylessa Duskwhisper
98209|Bloom of the Heavens (2/2)|A|||22|1437|Sylessa Duskwhisper
98215|Dragon Scales, Post Burnt Tails||||39|1445|Drazzit Dripvalve
98216|Understanding Our Present|A|||23|1437|Prospector Whelgar
98223|Old Habits|A|||23|1437|Tattered Spellbook
98231|Active Ingredient||||39|1445|Gizzix Grimegurgle
98233|Sword in the Slime|A|||36|1445|Guard Jameson
98240|Crimson Crate Delivery|A|||19|1437|James Halloran
98245|Razormaw Needling|A|||21|1437|Howin Kindfeather
98246|Trying Times|A|||21|1437|Howin Kindfeather
98247|Shipping Label|A|||10|1433|Marcy Baker
98248|Shipping Label|H|||10|1413|Dokimi
98282|Alchemical Hazards|A|||20|1437|Caitlin Grassman
98283|Carnage|A|||22|1437|Rethiel the Greenwarden
98293|Forced Disarmament|A|||22|1437|Dragonmaw Armaments
98298|Arugal's Folly (5/5)|H|||9|1421|Dalar Dawnweaver
98300|Word to Ironforge|A|||24|1437|Howin Kindfeather
98310|Gleaning Our Future|A|||24|1437|Prospector Whelgar
98313|For Further Study|A|||24|1437|Prospector Whelgar
98321|Flintfire's Shipment|A|||4|1426|Tognus Flintfire
98323|Secure the Mountain (3/3)|A|||4|1426|Mountaineer Gretchen
98326|Frosthowl|A|||5|1426|Gretta Ganter
98342|The Great Cat Spirit (3/3)|H|DRUID||20|1450|Great Cat Spirit
98387|Blackrock Blockade|A|||18|1433|Marshal Marris
98392|Darkness in the Glade|A|||6|1438|Sentinel Arynia Cloudsbreak
98396|The Great Cat Spirit (3/3)|A|DRUID||20|1450|Great Cat Spirit
98403|Twisted Hatred (2/2)|A|||4|1438|Tallonkai Swiftroot
98404|The Great Windborne Cat Spirit||||20|1450|Avatar of Saeyleenan
98407|Show of Force|A|||11|1433|Deputy Feldon
98423|The Treaty of Understanding|A|||9
98424|Fizsprocket's Notes|H|||5|1412
98427|Ceasing Operations|H|||5|1412|Morin Cloudstalker
98435|Thunderhorn's Report|H|||4|1412|Mull Thunderhorn
98459|A Lack of Virtue|A|||18|1424|Tom "Half-fish" Wilson
98461|Unrequited Love|A|||18|1439|Archaeologist Hollee
98462|Shroud of the Winter Wilds (2/2)|||r|55|1452|Evie Whirlbrew
98471|Message from the Supreme Magister|A|||30
98476|More Unstable Magic|H||r|48|1412|Nuara Tremorhoof
98477|Unstable Magic|H|||48|1412|Nuara Tremorhoof
98517|Call of Fire|H|SHAMAN||10|1456|Beram Skychaser
98529|Junkboxes Needed (2/2)|||r|50|1416|Fahrad
98545|Leonid's Letter|H|||10|1420|Leonid Barthalomew the Revered
98574|Hallowed Memorandum|A|PRIEST|||1426|Sten Stoutarm
98575|Tainted Tablet|H|WARLOCK|||1411|Gornek
98576|Glyphic Parchment|H|MAGE|||1411|Gornek
98581|Archaic Rune|A|SHAMAN|||1426|Sten Stoutarm
98601|A Difficult Path|H|PALADIN|||1420|Shadow Priest Sarvis
98685|Libram of Binding||||54||Lorekeeper Lydros
98815|Highland Hides|A|||24|1437|James Halloran
98823|Earthen Echo|H|||24|1456|Bashana Runetotem
98824|Prehistoric Prism|A|||24|1437|Prospector Whelgar
98887|Conflict at Darkspear Islands|H|||30||Horde Warbringer
98888|Conflict at Darkspear Islands|H|||30||Horde Warbringer
98889|Conflict at Darkspear Islands|H|||40||Horde Warbringer
98890|Conflict at Darkspear Islands|H|||40||Horde Warbringer
98891|Conflict at Darkspear Islands|H|||50||Horde Warbringer
98892|Conflict at Darkspear Islands|H|||50||Horde Warbringer
98893|Conflict at Darkspear Islands|H|||60||Horde Warbringer
98894|Conflict at Darkspear Islands|H|||60||Horde Warbringer
98895|Darkspear Islands Clash|A|||30||Alliance Brigadier General
98896|Darkspear Islands Clash|A||r|30||Alliance Brigadier General
98897|Darkspear Islands Clash|A|||40||Alliance Brigadier General
98898|Darkspear Islands Clash|A||r|40||Alliance Brigadier General
98899|Darkspear Islands Clash|A|||50||Alliance Brigadier General
98900|Darkspear Islands Clash|A|||50||Alliance Brigadier General
98901|Darkspear Islands Clash|A|||60||Alliance Brigadier General
98902|Darkspear Islands Clash|A|||60||Alliance Brigadier General
98969|The Eyes of the Spire (Harbinger)|||r|60|2482|Loren Ravenlock
98970|The Eyes of the Spire (Warden)|||r|60|2482|Loren Ravenlock
98974|The Eyes of the Spire (Sentinel)|||r|60|2482|Loren Ravenlock
98979|The Weight of the World (Sentinel)|||r|60|2482|Loren Ravenlock
98981|The Weight of the World (Harbinger)|||r|60|2482|Loren Ravenlock
99004|The Weight of the World (Warden)|||r|60|2482|Loren Ravenlock
99008|Blood Pact (Warden)|||r|60|2482|Loren Ravenlock
99010|Blood Pact (Sentinel)|||r|60|2482|Loren Ravenlock
99015|Blood Pact (Harbinger)|||r|60|2482|Loren Ravenlock
99019|Heart of Flesh, Heart of Stone (Harbinger)|||r|60|2482|Loren Ravenlock
99020|Heart of Flesh, Heart of Stone (Warden)|||r|60|2482|Loren Ravenlock
99025|Heart of Flesh, Heart of Stone (Sentinel)|||r|60|2482|Loren Ravenlock
99027|A Kingly Tribute (Harbinger)|||r|60|2482|Loren Ravenlock
99030|A Kingly Tribute (Sentinel)|||r|60|2482|Loren Ravenlock
99033|A Kingly Tribute (Warden)|||r|60|2482|Loren Ravenlock
99036|The Path of Frost (Harbinger)|||r|60|2482|Loren Ravenlock
99039|The Path of Frost (Sentinel)|||r|60|2482|Loren Ravenlock
99042|The Path of Frost (Warden)|||r|60|2482|Loren Ravenlock
99049|Threat from Below|H|||9|1411|Heglan Shadeeye
99050|The Great Tree Provides|A|||4|1438|Byancie
99051|Threat from Below|H|||9|1411|Orgnil Soulscar
99052|Threat from Below|H|||10|1411|Orgnil Soulscar
99073|Easing Suffering|A|||4|1438|Byancie
99080|Drive Them Out|H|||4|1412|Baine Bloodhoof
99081|Grim Tidings|H|||4|1412|Malah Longwind
99101|Our Ancient Enemy|H|||4|1412|Brave Wildrunner
99127|A Net Disaster|A|||4|1429|Jason Mathers
99130|An Enticing Offer|A|||4|1429|Remy "Two Times"
99134|Discipline|H|||4|1420|Executor Zygand
99141|Patience|H|||4|1420|Executor Zygand
99142|Tomb Weed|H|||5|1420|Junior Apothecary Holland
99143|Bottles and Baubles|A|||4|1429|Lee Brown
99152|As Above, So Below|H|||10|1420|Hilda the Breaker
99153|The One That Got Away|H|||10|1420|Ephram Barbaro
99156|Rear Guard Patrol (2/2)|H|||6|1420|Deathguard Linnea
99158|Dawn in the Mountains|A|||5|1426|Maxan Anvol
99159|Finding Warmth|A|||5|1426|Father Gavin
99161|Rime's Wrath (2/2)|A|||5|1426|Father Gavin
99162|Treacherous Cold|A|||5|1426|Father Gavin
99187|The Reliquary of Tyr|H|PALADIN||50|1420|Knight of Mourning
99191|A Donation of Wool|A|||12|1416|Belanaa Windveil
99192|A Donation of Silk|A|||26|1416|Belanaa Windveil
99193|A Donation of Mageweave|A|||40|1416|Belanaa Windveil
99194|A Donation of Runecloth|A|||50|1416|Belanaa Windveil
99196|A Donation of Wool|H|||12|1412|Oura Stormspinner
99197|A Donation of Silk|H|||26|1412|Oura Stormspinner
99198|A Donation of Mageweave|H|||40|1412|Oura Stormspinner
99199|A Donation of Runecloth|H|||50|1412|Oura Stormspinner
99200|Additional Runecloth|H||r|50|1412|Oura Stormspinner
99257|A Heart of Crystal||||35|2652|Historian Biraxas
99258|Mana Mania||||35|2652|Historian Biraxas
99411|Kyle's Gone Missing!|H|||5|1412|Ahab Wheathoof
]==],
	-- item:quest, then x and how many it needs, s = the item starts it, p = part of it, g = you get it from it.
	-- After those: k = it's a key, u = it has a use.
	itemRows = [==[

159:16x1,99050x1,u
182:6x1
723:22x8
725:102x8
729:38x3
730:38x3,91920x3,92110x3
731:38x3
732:38x3
735:71p
737:48x1,573x1,u
738:49x1
739:49x1
740:49x1
742:51x1
743:53x1
745:54p
748:59p
750:33x8,179x8
752:18x12
765:92109x5
769:86x4,317x4,95162x10
772:60x8
773:47x10
780:46x8
782:11x8
814:103x5
829:153x15
841:64x1
884:133x7
889:68p
910:70x1
915:214x10
916:74p
921:75x1,78p
929:715x1,u
938:79p
939:80p
957:61p
962:84p
981:87x1
1006:88x1
1013:89x5
1015:90x10
1019:83x6
1075:91x10
1080:92x5
1081:92x5
1083:94p,248p
1129:101x10
1130:101x5
1179:6962x1,7025x1,u
1206:2948x1,2950x1
1208:106p
1221:122x6
1251:8517,u
1252:107p
1256:112x4
1257:114p
1260:19x1
1261:115x3
1262:116x1,u
1274:117x5
1283:118p
1284:119p
1293:120p
1294:121p
1307:123s
1309:125x1
1325:131p
1327:132p,135p
1349:134x1
1353:141p
1357:136s
1358:138p
1361:139p
1362:140p
1381:142
1407:143p
1408:144p
1409:145p
1410:146p
1451:159p
1453:149p
1467:127x10
1468:150x8
1518:154p
1519:189x15
1524:209x18
1528:151x8
1529:1948x1
1532:582x20
1596:157p
1598:156x8
1637:160p,251p
1656:252p
1708:3375x1,u
1875:167x1
1894:168x4
1922:164p
1923:172
1931:176x1
1939:116x1
1941:116x1
1942:116x1
1946:177x1
1956:178p
1962:178s
1968:181x1
1971:184p
1972:184s
1987:622p
2004:218
2005:207x1
2006:207x1
2007:207x1,95748x1
2008:207x1
2113:223p
2161:230p,262p,265p,266p,453p
2162:231p
2187:233p
2188:234p
2223:123p
2239:147x1
2250:240p
2251:93x6
2252:198p
2296:92x5
2309:1582x5,7881x3
2310:1582x5
2314:7882x3
2317:94241x1
2318:768x12,769,8511
2319:8513
2320:375x1,769
2321:565x1
2378:101x10
2382:253x1
2447:8549,92109x5
2449:6123x5,6128x5
2454:1581x6,u
2455:1073x4,u
2458:1073x2,u
2466:205x4
2476:212x1
2536:267x8
2548:310p
2560:268p,269p
2561:256x1
2563:161p,199p
2589:1644x10,1648x10,1921x10,1961x10,9267x40,94434x10,k
2592:7791x60,7792x60,7802x60,7807x60,7813x60,7820x60,7826x60,7833x60,99191x60,99196x60
2594:288x1,u
2604:9259x4
2606:278x1
2607:278x1
2609:274p
2610:280p
2611:277x9
2619:282p,420p
2625:286p
2628:291p
2629:290x1,k
2633:204x7,u
2634:204x1
2636:297x8
2637:298p,301p
2639:306p
2640:307x4
2658:299x1
2659:299x1
2660:299x1
2661:299x1
2666:311p
2667:312x1
2671:313x8
2676:315x6
2686:308x1,u
2696:320p
2702:321g,324x5,526x5
2712:322p
2713:271x1,531p
2719:328p,k
2720:329p
2722:332p
2724:333p
2725:339x1
2728:339x1
2730:339x1
2732:339x1
2734:340x1
2735:340x1
2738:340x1
2740:340x1
2742:341x1
2744:341x1
2745:341x1
2748:341x1
2749:342x1
2750:342x1
2751:342x1
2756:338x1,339g
2757:338x1,340g
2758:338x1,341g
2759:338x1,342g
2760:334p
2779:335x1
2784:335x1
2788:336p
2794:337s
2795:346p
2797:348x1
2798:347x5
2799:349x10
2806:353p
2828:354x1
2829:354x1
2830:354x1
2831:362x1
2832:36p
2833:357x1
2834:358x8
2837:361p
2839:361s
2840:8492,8532,95217x12
2841:86776x10
2842:2199x5,2948x1,2950x1
2843:500x9
2845:1578x6
2846:365x10
2851:1578x6
2855:404x7
2856:89x5
2857:1618x4
2858:367x5
2859:368x5
2865:94225x1
2868:716x1,2751x2
2872:369x4
2874:373s
2875:374x10
2876:375x5
2885:382x1,383p
2886:384x6
2894:384x1,u
2909:388x10
2924:385x5
2925:385x6
2926:391x1
2939:278x1
2956:396p
2997:565x1
2998:399x1
2999:400p
3014:20x10
3016:366p
3017:405p
3035:407p
3080:410s,431g
3081:411p
3082:408x1
3083:412x8
3084:412x8
3085:413p
3086:414p
3110:416x12
3117:417p
3155:422x1
3156:423x6
3157:423x3
3162:426x5
3163:426x3
3164:429x6
3165:430p
3172:418x3
3173:418x3
3174:418x3
3183:417x1
3218:99x6
3234:439p,440p,441p
3236:443x8
3237:444p
3238:445p
3240:7889x10,u
3241:96026x10,u
3248:252g
3250:446p
3251:446g,u
3252:449p
3253:447x6
3254:447x6
3255:450x1
3256:451x6
3257:451x6
3258:451x1
3264:376x6
3265:376x6
3266:381x12
3297:459x8
3317:460s
3318:461p
3337:464x8
3339:465p
3340:466x6
3347:469p
3348:471x6
3349:470x1
3353:478p,481p
3354:479x8
3357:1712x8
3371:9267x4,92109x5,99050x1
3372:2609x1
3383:94212x1,u
3385:94213x1,u
3387:94322x1,u
3388:515x1,94217x1,u
3390:94216x1,u
3391:94004x1,u
3397:484x4
3404:703x4
3405:483x1
3406:483x1
3407:483x1
3408:483x1
3409:488x3
3411:488x3
3412:488x3
3418:489x3
3421:2609x1
3425:491p
3460:492p
3466:9268x4
3467:498,k,u
3468:493p
3470:96874x5
3476:496x10
3477:496x1
3482:2754x2
3483:2754x2
3484:94228x1
3485:94226x1
3486:7890x7,8541x10,8806x10
3491:94224x1
3495:499p
3496:501x10
3497:502p
3498:508p
3499:498,k,u
3502:509x6
3505:512x7
3506:513p
3508:515p
3509:515x5
3510:515x5
3514:228x1
3515:480x1
3517:517x1
3518:525p
3520:524p
3521:511p,514p
3530:8604,u
3550:519x1
3551:519x1
3552:519x1
3553:520x1
3554:520x1,521p
3564:529x1
3575:1838x10,2761x40,8494,94974x12,94981x12
3576:8542
3577:4083x20,4781x1
3601:533x1,535g
3613:530x1
3614:126x1
3615:202x1
3616:206x1,591x1
3617:249x1
3618:279x1
3619:289x1
3621:425x1
3622:437x1
3623:442x1
3625:474x1
3626:523x1,566x1
3627:314x1
3628:377x1
3629:98x1
3630:386x1
3631:34x1
3632:180x1
3633:169x1
3634:424x1
3635:398x1
3636:104x1
3637:166x1
3638:296x1
3639:304x1
3640:378x1
3657:532x1
3658:540x5
3659:540
3660:542p
3668:522s
3672:537x1
3684:543x1
3688:544x1
3689:544x1
3690:544x1
3691:544x1
3692:546x30
3693:547x1
3701:550p
3703:535x1,u
3704:503x1,k
3706:551s,554p
3708:552x1
3710:553,k,u
3712:555x10,7321x10
3713:555x1,1218x3,7321x1
3714:556x10
3715:557x4
3716:559x10
3717:560p
3718:510p
3719:565x1
3720:565x10
3721:563p
3745:k,u
3820:8503
3821:95818x5,95821x5
3823:715x1,94257x1,u
3824:94264x1,u
3825:3842x2,u
3827:3375x1,94262x1,u
3829:713x1,1193x1,u
3835:2753x4,7891x3
3836:2753x4
3837:94274x1
3838:570x8
3839:570x1
3842:2753x2
3848:94227x1
3851:2754x2
3853:1203x1,5284x4,5302x4,8781x2,94273x1
3855:5284x4,5302x4,8786x3,92818x2
3857:3375x1,9266x4
3860:2761x40,2762x40,2763x40,8545,95818x25,95821x12
3862:571x1
3863:572x10
3864:2763x4
3876:193x1
3877:197x1
3879:188x1
3880:208x1
3897:576
3898:578p,579
3900:580x12
3901:581x9,1712x30
3904:584x1
3905:584x1
3906:585x1
3907:585x1
3908:585x1
3909:586x1
3910:587x15
3911:589x1
3912:593x1,u
3913:592x1
3915:596x25
3916:598x25
3917:600x10
3918:605x10
3919:606x5
3920:604x1
3921:604x1
3922:607p
3923:601x6
3924:609
3925:609
3926:609
3930:613x1,k,u
3932:614,8551x1
3935:618,8554x1
3960:602p
4016:621x12
4027:610x1,611,k,u
4028:623p
4029:617x10
4034:611x1
4053:575x2
4056:624s
4085:210p
4094:629x1
4098:594s
4103:630x1,k
4104:577x5
4105:628x1
4106:213
4231:96875x2
4234:8588,95818x15,95821x30
4239:1582x1
4245:94250x1
4252:94244x1
4254:94245x1
4265:8780x8,8787x8,u
4278:627x4
4304:2847x10,2854x10,8515,8590,94974x4,94981x4
4306:2746x3,4449x15,7793x60,7798x60,7803x60,7808x60,7814x60,7821x60,7827x60,7834x60,9259x40,99192x60,99197x60
4313:94252x1
4317:94251x1
4321:94255x1
4329:94309x1
4338:7794x60,7799x60,7804x60,7809x60,7817x60,7822x60,7831x60,7835x60,9268x40,96081x20,99193x60,99198x60
4358:92749x10,u
4363:7894x5,92911x4
4369:6581x1
4371:174x1,2609x1
4373:94234x1
4375:7895x7
4380:94236x1,u
4381:94232x1,u
4383:94231x1
4384:3639,94230x1,u
4389:714x1
4392:1371x1,3639x2,3641x2,3643x2,94281x1,u
4393:94282x1
4394:3639,u
4395:94283x1,u
4396:94280x1,u
4405:92911x1,u
4407:3639x1,3641x1,3643x1,u
4429:632p
4432:637p
4433:637s
4435:642x12
4440:639x1
4441:647p
4450:640x11
4453:641p
4457:619x10,u
4458:643x1
4466:644x1
4467:645p
4468:646p
4469:652x1
4470:80001x1
4471:80001x1
4472:656,u
4473:656x1
4479:1714x8,u
4480:1714x8,u
4481:1714x8,u
4482:658x1
4483:651x1,k
4484:651x1,k
4485:651x1,k
4487:662x1
4488:662x1
4489:662x1
4490:662x1
4491:666g
4492:666x10
4493:668p
4494:670p
4495:671x10
4502:669p
4503:691x10
4506:682x15
4510:673x1
4512:672x10
4513:701x12
4514:683p
4515:684x1
4516:685x1
4517:685x1
4518:692x1
4519:692x1
4520:692x1
4521:689x5
4522:691x4
4525:693x1
4526:674p
4527:694
4528:702p
4529:695p,k,u
4530:696x1
4531:696x1
4532:696x1
4533:697p
4536:91736x4,u
4551:680x1
4582:7901x5
4589:7842x10
4595:619x5,u
4600:79236x1,u
4610:704x4
4611:705x9
4612:706
4613:708s
4614:635s
4615:717x1,779g,793x1,795g
4616:719x1
4621:762x1
4622:725p
4623:94258x1,u
4625:8580
4626:710x10
4627:711x3
4628:712x5
4629:718x1
4630:733x7
4631:709x1
4635:722x1,723p,724p
4639:735,736,k,u
4640:732x1,782x1,k,u
4641:735x1,736x1
4644:735x1,736x1
4645:717x1,779g,793x1,795g
4646:735x1,736x1
4648:727p,728p
4649:735p
4650:736p
4654:741p
4702:746,u
4703:746x5
4739:747x7
4740:747x7
4742:750x10
4751:743x8
4752:744x6
4753:744x6
4755:753x1
4758:748x6
4759:748x4
4769:761x8
4770:757x12
4783:763p
4801:756x6
4802:756x6
4803:759x8
4804:766x1,4804x3
4805:766x1
4806:766x1
4807:766x1
4808:771x2
4809:771x2
4819:765x1
4823:772p,u
4834:751p
4841:776x1
4843:779s,795s
4844:779s,795s
4845:779s,795s
4846:777p
4847:778x1
4848:780x8
4849:780x8
4850:781p
4851:781s
4852:94286x1,u
4854:770s
4859:794x1
4862:789x10
4863:825x3
4864:808x1
4866:826x1
4869:806x1
4870:791x8
4871:827x6
4881:830s
4883:831p
4886:813x4
4887:818x4
4888:818x8
4890:815x3
4891:816x1
4892:817x4
4893:821x5
4894:821x5
4895:821x1
4896:822x1
4897:822x1
4898:822x5
4903:832s
4904:812x1
4905:790x1
4918:834x5
4926:819s
4986:924,k,u
4992:840p
4995:842p
5006:843x1
5012:848x4
5017:846x6
5018:846x6
5019:846x6
5021:849,k,u
5022:850x1
5023:851x1
5025:852x1
5026:1525x1,94466
5027:853p
5030:855x15
5038:857x1
5040:691x1
5050:858x1,k
5051:862x8
5054:902p
5055:865x5
5056:866x8
5058:868x12
5059:868,k,u
5060:2282p
5061:3281x1
5062:869x12
5063:872x1
5064:867x8
5065:875x6
5067:876x1
5068:877,k,u
5072:879x1,906p
5073:879x1
5074:879x1
5075:889x10,5042x4,5043x4,5044x4,5045x4,5046x4,5052x1
5076:888x1
5077:888x1
5078:891x10
5080:890p,892p
5084:895x1
5085:899x60
5086:845x4
5087:844x7
5088:894p
5089:901x1,k
5092:893x1
5093:893x1
5094:893x1
5095:8524,u
5096:903x7
5097:896x1
5098:880x8
5099:883s
5100:881x1
5101:882x1
5102:884s
5103:885s
5104:873x1
5117:7902x5
5134:7899x5
5138:897s
5143:907x3
5164:913x1
5165:905,k,u
5166:916x10
5167:917x1
5168:918x8,922p
5169:919
5170:923x5
5179:927s
5184:921x1
5185:921x1,k,u
5186:928p
5188:935p
5189:930p
5190:931p
5203:861x4
5204:937x6
5217:941p
5218:941g,u
5219:940p
5220:490x15
5221:932
5233:943x1
5234:943x1
5251:944p,949s,960g,961g,u
5270:947x1
5271:947x5
5272:950p
5273:951x6
5334:959x1
5336:955x8
5338:956x1,957,k,u
5339:962x10
5348:966x4
5352:968s
5354:967p
5359:971x1
5360:958x7
5366:970
5382:963x1
5383:1143x1
5384:k,u
5385:983x6
5386:986x5
5388:1045x1,1046x1
5390:952p
5391:997p
5411:754,u
5412:1001x3
5413:1002x6
5414:1003x4
5415:758,u
5416:760,u
5424:1007x1
5437:1010x5
5440:1011x1
5442:1014x1
5445:1009x1
5455:1016x1
5456:1016,u
5460:1020p
5461:1031x1
5462:1028g,1029p,1030p,1045p,1046x1,u
5463:1023x1,1024p
5464:1026x1
5465:4161x7
5469:2178x5
5475:1026,k,u
5481:1032x16,6441x16
5490:1008x20,6442x20
5493:1033x1
5494:1034x5
5505:1023p
5507:94229x1,u
5508:1035x1
5519:1027x1
5520:1038x1
5521:1038,k,u
5533:973x1
5534:129p
5535:1049x1
5536:1050x1
5537:1017x1
5538:1051x1
5539:1052p
5540:94220x1
5541:94222x1
5544:1054x1
5547:1028p
5570:1069x15
5582:1058x5
5583:1058x1
5584:1058x5
5585:1058x30
5588:1067p
5594:1060p
5619:929x1,u
5620:1066x5
5621:933x1,u
5628:1065p
5633:94261x1,u
5634:94215x1,u
5635:2751x2
5638:1086,u
5639:929x1
5645:933x1
5646:934,4441x1
5659:1083x8
5664:1084x1
5669:1076x1
5675:1078x8
5686:1088x1
5687:1089,k,u
5689:1089x1,k
5690:1089x1,k
5691:1089x1,k
5692:1079,u
5693:1079,u
5694:1079,u
5695:1079,u
5717:1080x1,1091p
5718:1079x1
5731:1077p
5732:1074p
5733:1092p
5734:1093x1
5735:1094p
5736:1096x1
5738:1079p,1080p
5739:7883x3,92817x1
5766:94247x1
5770:1796x1
5790:1100p
5791:1100s
5792:1101x1
5793:1102x1
5794:1104x6
5795:1105x9
5796:1107x10
5797:1108x10
5798:1110x30
5799:1111p
5800:1112p
5801:1109x1
5802:1114p
5803:1116x10
5804:1117p
5805:1113x20
5806:1119p,1120p,1121p
5807:1122p
5808:1134x12
5809:1135x10
5810:1136,u
5811:1136x1
5824:1139x1
5825:1142x1
5826:1118p
5827:1106p
5830:1164x1
5831:1164x1
5832:1164x1
5833:1192x4
5834:1166x1
5835:1166x1
5836:1166x1
5837:1131x1
5838:1136p
5840:1169x15
5841:1169x15
5842:1153x1
5843:1150x1
5844:1151x1
5845:1150,u
5846:1145p
5847:1177x12
5848:1176x10
5849:1179p
5850:1146p
5851:1182,k,u
5852:1182x1,1183p
5853:1148x3
5854:1148x5
5855:1148x1
5860:1154x1
5861:1160x1
5862:1187x1,1188p
5865:1189p
5866:1194p
5867:1195x1,u
5868:1195x1,1196p,1197p,k,u
5869:1197x1
5876:1221x6
5877:1148s
5879:1199x10
5880:1221x1,u
5881:1200x1,6561x1
5882:1202x1
5883:1204x8
5884:1206x40
5897:1221x1
5917:1219p,1220p,1238p
5918:1239p,1240p
5919:1251p,1253p,1276p,1319p,1321p
5938:1258x12
5942:1261x1,1262p
5945:1205x1
5946:1242p
5947:1244x1,1245p
5948:1241p
5950:1252p,1269p
5952:1275x8
5958:94239x1
5959:1322x6
5960:1243p
5965:94293x1
5996:94219x1,u
5997:1581x2,u
5998:1338p
6016:1358p
6037:50x1,2762x5,4083x10
6040:2758x6
6041:94270x1,u
6048:94214x1,u
6049:94263x1,u
6050:94256x1,u
6052:94259x1,u
6064:2279s,2280s,2946p,2966p,2967p,2977p
6065:1364x1
6066:1365x1
6067:1366x15,1387x15
6069:1370x6
6071:1389x6
6072:1374
6073:1375
6074:1380,1381,96222,k,u
6075:1288s
6077:1380,1381,96222x1,k
6079:1384x10
6080:1383x5
6081:1383x1
6082:1383x1
6083:1369x3
6086:1388p
6089:1391p
6091:1395p
6145:264p,u
6146:1398x8
6166:1419x30
6167:1420p
6168:699x6
6169:698x8
6170:1421x1
6172:1423s
6175:1424x10
6178:1425p
6181:1445x20
6184:1430x10
6190:1373x1
6193:1429p
6196:1392s
6212:1446x1
6214:1618x4
6245:1456x1,1457p
6246:1458x10
6247:1458x10
6248:1459x7
6249:1459x3
6250:1466x10
6251:1466x10
6252:1466x10
6253:1467p
6257:1452x3
6258:1452x3
6259:1452x3
6263:94248x1
6264:94254x1
6265:4784x1
6281:1470x3
6283:1013x1
6284:1471,u
6285:1473x1
6286:1474,u
6287:1469p
6288:1475x10
6312:1476x1
6313:1476
6435:1435x15
6436:1435x15,u
6441:1481x1,8458
6442:1482x1
6443:1486x20
6450:8520,u
6451:8496x30,8810x30,u
6462:1492p
6464:1491x6
6479:1465p
6486:1498x5
6487:1485x8
6488:3065p
6497:1s
6529:95065x1,u
6530:95065x3,u
6534:1503x1
6535:1501x1
6624:1511p,1515p
6625:1512p
6626:1513,u
6634:1519x2
6635:1517p,1520p,94374p,94472,u
6636:1526,94466,94473,u
6637:1103,94501,u
6640:1516x2
6652:1525x1,94466
6653:1524g,1526p,94465p,94467p,98517x1
6654:1527g,94467,94468p
6655:1526x1,94467
6656:1518p,1521p,94375p
6658:829p
6684:1221x1,u
6712:94233x1
6717:1579x8
6718:1580x12
6753:1599x3
6766:1435,1480s
6767:1439x1
6775:1642s
6776:1649s
6781:1665p
6782:1667x1
6783:1667,k,u
6785:1598x1
6799:1678x1
6800:1681x1
6805:1683x1
6808:1686x8
6809:1686x1
6810:1688
6812:942p,1692p
6838:1701x50
6839:1701x12
6840:1701x1,1844x1
6841:1701x1,1838x1
6842:1701p
6843:1702p
6844:1705x20
6845:1705x1
6846:1787x1
6847:1784x1
6848:1708x20
6849:1710x20
6851:1712x1
6866:1779p,1781p,1783x1,1786x1,u
6887:8528,8613,u
6894:1713x1
6895:1654x1
6912:1738x1
6913:1739,u
6914:1740x3
6915:1740x1
6916:1645g,1646s
6926:1700p,1703p,1704p
6928:1689,u
6929:1712p
6930:1804x3,1805x3
6931:1802x1,1803x1,u
6952:317x2
6989:4783x10
6990:4783x1
6991:4784x2
6992:1655x1
6993:1654x1
6994:1654x1,95036x1
6995:1442x1,95042x1
6996:1654p
6997:1802x1,1803x1,u
6999:1795,u
7006:1804p,1805p
7048:94249x1
7061:94315x1
7063:94306x1
7067:8410x1,8411x1
7068:8410x1,8411x1
7069:8410x1,8411x1
7070:8410x1,8411x1
7075:5144x2,5146x2
7077:5144x2,5146x2
7078:5124x2
7079:5144x2,5146x2,8497x4,8804x4,8856x4
7080:9232,9234,9235,9236,9237,9238,9239,9240,9241,9242,9243,9244,9245,9246
7081:5144x2,5146x2
7083:1654x1
7119:1824x5
7126:1838x15
7127:1838x10
7128:1842x7
7131:1846x8,u
7134:1846x8
7206:1861x1
7207:1861,u
7208:1858,k,u
7209:1858,1963x1
7226:1880x1
7227:1882x1
7231:1886x1,1898p
7247:1920x1,1960x1,u
7249:1921x6
7266:1938x1
7267:1940x8
7268:1944x1
7269:1944,u
7270:1945x12
7272:1948x1
7273:1948,u
7274:1951x1
7284:94246x1
7291:1799x1,1954x1
7292:1920x3,1960x3
7293:1961x6
7294:1899x1,1978p
7295:1858x1
7297:55x1,u
7306:1998x1
7308:1920x1,1960x1,u
7309:1999x1
7343:2038x1
7345:2038x1
7346:2038x1
7349:94240x1
7358:94242x1
7365:2040x1
7371:94243x1
7376:2038x1
7378:94294x1
7391:94298x1,u
7442:2078,2098g,k
7464:1504,u
7498:2098x1,k
7499:2098x1,k
7500:2098x1,k
7506:94235x1,u
7516:1948p
7566:1821x1
7567:1821x1
7568:1821x1
7569:1821x1
7586:2118,u
7587:1838p
7626:1656p
7627:2159p
7628:8p
7629:2161p
7646:2160p
7666:2198s,2283x1
7667:2200g,2204s,3375g,u
7668:2201p,2339p
7669:2201x1,2339x1
7670:2201x1,2339x1
7671:2201x1,2339x1
7672:2204x1,2339x1
7674:2205p
7675:2206x1
7715:2239p
7733:k,u
7735:2241p
7737:2242x1
7766:1535,u
7767:1534,u
7768:1536,u
7769:1535
7770:1534x1
7771:1536x1
7810:220p,94501p
7811:63,94502p
7812:63x1,94502
7813:96p,94505p
7846:2258x10,2500x10
7847:2258x5,2500x5
7848:2258x5,2500x5
7866:2203,2501,u
7867:2203x3,2501x3
7870:2203g,2501g
7871:2282x1
7886:2318p,2338p
7887:2340p
7906:2358
7908:2359x1
7910:4083x2,5124x4
7922:2756x4,94268x1
7923:2359x1,k
7926:2772x1
7927:2773x1
7928:2771x1,94271x1
7929:94327x1
7930:2773x2
7931:2771x2
7933:2772x2
7935:5283x1,5301x1
7936:5283x2,5301x2,8540x3,8805x3,u
7937:5283x4,5301x4
7941:5284x2,5302x2,94279x1
7942:94272x1
7943:94276x1
7945:5284x2,5302x2,7892x1
7947:94333x1
7956:2752x4
7957:2751x2
7958:2752x4
7963:2756x4
7964:94275x1,95184x8,u
7966:8541x10,8806x10
7968:2381x1
7969:94328x1,u
7972:8256x1
7974:6610x10
8009:2418x8
8026:2342x1
8027:1360x1
8046:2359p
8047:17x12,2202x12
8048:2438x1
8049:2459
8050:2459x1
8051:2458p,u
8052:2418x8
8053:1956x1
8069:94237x200
8070:2439x1,2440x1
8072:2478x1,k
8073:2478x1
8074:2478x1
8087:2479p
8136:2499x1
8149:2561,u
8150:8586,8763x1,8799x1
8152:8785x6
8153:2848x1,2849x1,2850x1,2851x2,2852x2,2855x1,2856x1,2857x1,2858x2,2859x2
8155:2520,u
8165:5141x10,5145x10
8170:5518x8,5519x8,8600
8173:2848x6,2855x6,u
8174:94292x1
8175:2850x2,2857x2
8176:2850x2,2857x2
8185:7884x1
8187:2849x2,2856x2
8189:2849x2,2856x2,94302x1
8191:2852x2,2859x2
8192:94299x1
8193:2851x2,2858x2
8197:2851x2,2858x2
8198:2852x2,2859x2
8200:94301x1
8201:94300x1
8203:5141x2,5145x2
8204:5141x2,5145x2
8210:94296x1
8211:5143x1,5148x1
8214:5143x1,5148x1,94295x1
8217:94297x1
8218:94303x1
8244:2521,93685x1,93686x1
8344:2518x1
8363:2541
8391:2581x3,2582x3,2603x2,2604x2
8392:2581x2,2582x2,2583x3,2584x3,2585x1,2586x1
8393:2581x1,2582x1,2583x2,2584x2,2585x3,2586x3
8394:2583x1,2584x1,2601x10,2602x10
8396:2585x2,2586x2,2601x2,2602x2,2603x10,2604x10
8411:4481x1,u
8424:4463x1,u
8428:2605x1
8429:2605
8430:2605
8431:2609x1
8443:3161x30
8463:2623x1
8483:379x5,841x10,1707x5,1878x5
8523:238p,243p,654
8524:379g,654s,841g
8525:232p
8526:2641x1,u
8527:864p
8528:2661p
8544:8607,u
8545:8496x30,8810x30,u
8548:2768x1
8564:2741x1,8893x1
8584:992x1,u
8585:992x1
8587:82x5
8593:10x1
8594:113p
8603:2606p
8623:351s
8643:2741g,2747x1,8893g
8644:2741g,2748x1,8893g
8645:2741g,2749x1,8893g
8646:2741g,2750x1,8893g
8647:2741g,8893g
8663:2757p,2759p
8683:2746x2,u
8684:77x10
8685:81p
8686:2760p
8687:392p,393p
8703:2765g,u
8704:485s
8705:2766s
8707:2770x1
8723:2781x1
8724:2782p
8831:8505,8582
8836:7642x10,8509,97179x10
8846:4201x4
8923:97291x1
8932:6610x20,u
8949:94266x1,u
8951:94218x1,u
8956:8778x6,8785x8,u
8973:2821x10,2822x10
9060:94269x1
9061:8586,8778x5,8924x1,94265x1
9088:94320x1,u
9144:94267x1,u
9153:2841x1
9173:2843g
9189:2845,u
9224:94316x1,u
9233:94319x1,u
9234:2846x1
9235:2853p
9236:2860p
9237:2862x10
9238:2865x5
9240:k,u
9244:2873x1
9245:2874p
9246:2875x1
9247:2869x10
9248:2870x1,2871p
9250:2876s
9251:2882x1,u
9252:2882x1,u
9253:2882x1,u
9254:2882s
9255:2879
9256:2879
9257:2879
9258:2879
9259:2880x5,2881x5
9263:2879,u
9264:7626x10,u
9265:2882g
9266:2903p
9275:2882x1,k
9277:2922x1
9278:2924x12
9283:2926,u
9284:2926x1
9299:2841x1,k,u
9306:2879x1,2942s
9307:2942s
9308:2951x1,2952x1,2953x1,4601x1,4602x1,4603x1,4604x1,4605x1,4606x1
9309:2928x24
9313:7896x36,u
9316:2930x1
9319:2932,u
9320:2932
9321:2933p
9322:2934x1
9323:2937,u
9324:2937x1
9326:2945s
9328:2944,u
9329:2941p
9330:2944x1
9331:2943p
9362:2948x1,2950x1
9364:2962,u
9365:2962x1
9366:94278x1
9368:2972p
9369:2973
9370:2978s
9371:2979x1,3002p
9436:2938p
9437:654,u
9438:654x8
9439:654,u
9440:654x8
9441:654x8
9442:654,u
9460:2974x20
9462:2976p
9463:2987x12
9466:2987,u
9468:2990p
9471:2991x1
9472:2994,k,u
9507:3022p
9523:3042x20
9528:3062x1
9530:3062,u
9542:3100p
9543:3106p
9544:3112p
9545:3116p
9546:3095p
9547:3091p
9548:3103p
9550:3109p
9551:3118p
9552:3093p
9553:3087p
9554:3083p
9555:3102p
9556:3110p
9557:3119p
9558:3113p
9559:3096p
9560:3088p
9561:3085p
9562:3084p
9563:3107p
9564:3082p
9565:3092p
9566:3108p
9567:3117p
9568:3089p
9569:3097p
9570:3101p
9571:3104p
9572:3111s
9573:3114p
9574:3098p
9575:3086p
9576:3105p
9577:3115p
9578:3099p
9579:3090p
9580:3120p
9581:3094p
9589:3128x6
9590:3128x2
9591:3128x20
9592:3128x40
9593:3126x3
9594:3123x10
9595:3124x10
9596:3125x8
9597:3127x7
9606:3126x3,u
9618:3123x10,u
9619:3124x10,u
9620:3125x8,u
9621:3127x7,u
9628:3122p
9629:3121p
9738:914x1
9739:914x1
9740:914x1
9741:914x1
9978:3161g
9998:94310x1
10000:3181s
10004:94307x1
10005:3181p,3182p
10008:92814x1,94313x1
10009:94311x1
10022:3201p
10023:94305x1
10025:94358x1
10036:94355x1
10042:94314x1
10048:94253x1
10050:94304x1
10052:94312x1
10283:1359p
10327:881,u
10338:882,u
10414:1489p
10420:3341x1
10438:3361x1
10439:3364p
10440:3365p
10441:6981s
10442:3372x1
10443:3368s
10444:3449x1,u
10445:3449,3461p,k,u
10446:3566x1
10447:3566x1
10450:3381
10458:3378x1
10459:3376x1
10465:3528x1,u
10466:3446p
10467:3385x1
10498:94289x1
10500:94287x1
10501:94284x1
10504:94335x1
10507:3639,u
10509:3442x4
10511:3442x4
10514:94288x1,u
10515:3454p,3463,k,u
10538:3517x1,3518p
10539:3517x1,3541p
10540:3517x1,3542p
10541:3517x1,3561p
10548:94341x1,u
10551:3443x8
10552:3452x1
10556:3444x1
10559:3639x6,3641x6,3643x6
10560:6026x8,94285x1
10561:4244x1,91564x2
10562:6026x8,u
10563:3449x1
10564:3449x1
10565:3449x1
10566:3449x1
10569:3481p
10575:4022x1,4023x1
10589:3374s
10592:94260x1,u
10593:3501x1,3502x1
10597:3506,91500x1,91531p
10598:3510x1
10599:3510x1
10600:3510x1
10610:3511p
10621:3513s
10622:3514,u
10639:3521x7
10640:3521x1
10641:3521x4
10642:3522p
10649:3369,3370
10660:3527x1
10661:3527x1
10662:3528x1
10663:3528,u
10678:3562p
10679:3564p
10680:3563p
10681:3565p
10682:3523p
10687:3568,u
10688:3568,u
10689:3568,u
10690:3568,u
10691:3568x1
10692:3568x1
10693:3568x1
10694:3568x1
10699:3520,u
10712:3569p
10714:3602x20
10715:3601x1
10717:3601x1
10718:3601x1
10722:3601x1
10738:3621p
10753:3627x1
10754:3627x1
10755:3627x1
10757:3628,k,u
10759:3628
10789:3526p,3629p,3630p,3632p,3633p,3634p,3635p,3637p,4181p
10790:3641g,3643g,3645g,3647g
10791:3644g,3646g
10792:3638x1,u
10793:3640,u
10794:3642,u
10819:3661x15
10831:3602g,u
10832:3602g
10839:3602
10840:3602
10958:3741x1
10999:3802x1
11018:3761x20,3764x20,4496x5
11022:3781g,3782g
11040:3785x10,3786x10,3791x10,3792x5,3803x10,3804x10
11058:3822x1
11079:3825,k,u
11080:3824x1
11102:3841p
11103:3781p,3782p
11104:3845x1
11105:3845x1
11106:3845x1,k
11107:3845s
11108:3845g
11109:3861x1,u
11112:3881x1
11113:3881x1
11114:3882x8
11116:3884s
11119:3904x8
11125:3905p
11126:3907x1
11127:3902x6
11128:6026x1,94221x1
11129:3911,7201x10
11131:3883x1
11132:3883,u
11133:3908p
11135:92755x3,u
11136:3912p,3913p
11142:3921p
11143:3922x15
11144:94277x1
11146:3923p
11147:3924x1,u
11148:3924x1,u
11149:3924x1
11162:3914p
11169:4005,u
11172:4005,4084x11
11173:4005,4084x1
11174:4107x1,4112x1,5886x1,5891x1,u
11178:8779x1,8807x1
11179:3962x1
11184:4284x7,4382x10,4384x10,4386x10
11185:4284x7,4381x10,4382x10,4383x10
11186:4284x7,4383x10,4384x10,4385x10
11188:4284x7,4381x10,4385x10,4386x10
11227:4021x1
11230:4024x1
11231:4024,u
11242:3909,4041
11243:3909x1,3912x1,u
11266:4061x10
11267:4062p
11268:4063x1
11269:4063x10
11270:3638
11282:3642x1
11283:3640x1
11286:4121x1,4122p,u
11309:4123x1
11312:4126x1,4134x1
11313:4136x1
11315:4144x3,4148,5150x15
11316:4141x15,4142p
11318:4143x5,4146x5
11319:4146p
11320:4148g,u
11325:4295x2,7946x2,u
11366:4183p
11367:4184p
11368:4186p
11370:7627x25
11371:8947x3
11404:7903x10,7943x10
11405:4201x10
11407:7900x5
11412:4201,u
11413:4201x1
11445:4261p,u
11446:4264s
11462:4127p,4129p
11463:4135p,4281s
11464:4282x1
11465:4282x1
11466:4267p
11467:4283x50
11468:4286x20
11470:4296x1
11471:3843p
11472:4297x5
11476:4301x1
11477:4300x1
11478:4289x2
11479:4289x2
11480:4289x2
11482:4321g
11503:4101x15,4102x15
11504:4290x1
11509:4291x2
11510:4292x1
11511:4101g,4102g
11512:4106x5,4111x5,5885x5,5890x5
11513:4104x4,4109x4,5883x4,5888x4
11514:4105x4,4110x4,5884x4,5889x4
11515:4103x6,4108x6,5882x6,5887x6
11516:996x2,998x2,1514x2,2523x2,2878x2,3363x2,4103g,4104g,4105g,4106g,4107g,4108g,4109g,4110g,4111g,4112g,4113x2,4114x2,4115x2,4116x2,4117x3,4118x2,4119x4,4221x2,4222x2,4343x2,4401x2,4403x2,4443x3,4444x3,4445x3,4446x3,4447x4,4448x4,4461x3,4462x4,4464x2,4465x2,4466x2,4467x2,5882g,5883g,5884g,5885g,5886g,5887g,5888g,5889g,5890g,5891g
11522:3961p,3962,4005x1,u
11562:4381g,5247x5,u
11563:4382g,4484x4,u
11564:4383g,4482x4,u
11565:4384g,u
11566:4385g,u
11567:4386g,4483x4,u
11568:4292p
11569:4292,u
11570:4292,u
11583:4402x10
11590:7897x6,91564x1,94290x1,u
11617:4005g
11622:4463g,u
11642:4481g,u
11643:4482g,u
11644:4483g,u
11645:4484g,u
11646:4484g,u
11647:4484g,u
11648:4484g,u
11649:4484g,u
11668:939s
11674:939x5
11682:4441,u
11723:4450x1
11724:4450x1
11725:4450x20
11727:4450x1
11732:4463x1
11733:4481x1
11734:4482x1
11736:4483x1
11737:4484x1
11751:4483x1
11752:4463x1
11753:4482x1
11754:4463x1,4481x1,4482x1,4483x1,4484x1
11818:4451s,k
11829:4502x9
11830:4503x8
11831:4503x8
11833:4507,k,u
11834:4504x12
11835:4507x1
11837:4496x1
11843:4510p
11844:4508p,4509p
11885:k,u
11886:4542p
11914:4512,u
11947:4512x6
11948:4512,u
11949:4512x6
11951:4484x4,u
11952:4481x4,u
11953:4513,u
11954:4513x10
12060:4581p
12144:4735,k,u
12186:k,u
12190:94317x1,u
12191:982x1
12192:982x1
12207:6610x12
12209:8611,u
12210:8526,u
12219:4742x1
12220:1016
12230:4293,4661x1
12234:4293x5
12235:4294,4561x1
12236:4294x5
12237:1138x6
12238:1141x6,u
12241:4735x8
12242:3524x1,4723p,4728p,4730p,4733p
12262:4729,u
12263:4729x1
12283:4726x8
12284:4726,u
12286:4734,k,u
12287:4735,u
12288:4642,u
12289:4681x1,4722p,4727p,4732p
12291:4642x1
12292:4725p,4731p
12293:4784x1,4785g
12300:4743,u
12301:2969,k,u
12323:4743x1,u
12324:4743x1
12334:969x10
12335:4742x1
12336:4742x1
12337:4742x1
12339:4743g
12341:4763
12342:4763
12343:4763
12345:4982x1,5001x1
12347:4763,u
12349:4762x1
12350:4762,u
12352:4764x1
12355:4763
12356:4767x10
12358:4768x1
12359:5801x2,5802x2,6026x2,7653x20,7654x40,7655x20,7656x60,7657x50,7658x60,7659x20,8499,9234,9235,9236
12360:5067x5,5068x5,7630x3,7642x6,8728,9230,9234,9235,9236,96266x2,97179x6
12361:8728,9230,9232
12363:5063x8,9121,9122,98685x1
12364:8779x1,8807x1
12366:3783x10
12367:977x2
12368:4771x1,u
12383:978x10
12384:975g
12402:4787x1
12404:92189x2,u
12411:5065x1
12412:5065x1
12416:94326x1
12417:94325x1
12422:94329x1
12430:4801x3
12431:4802x3
12432:4803x3
12433:4807x3
12434:4804
12435:4805x3
12436:4806x3
12437:4765p
12438:4808p
12444:4809x8
12445:4810p
12450:4801g,u
12451:4802g,u
12455:4803g,u
12457:4804g,u
12458:4807g,u
12459:4805g,u
12460:4806g,u
12467:4821x1
12472:974,u
12524:4864x1
12525:4864x1
12530:4862x15
12558:4882s,4883p
12562:4903x1
12563:4903s
12564:4881s
12565:4506,u
12566:4505,u
12567:4505x1
12607:5166x10,5167x10
12622:4970x5
12623:4970x5
12627:4971,u
12630:4974x1
12635:2383p
12638:4972x5,4973x5
12642:4976p
12644:7893x8,7939x8,8541x10,8806x10,92189x2
12646:4963,u
12647:4962,u
12648:4962x1
12649:4963x1
12652:4983p
12655:5124x6,5247x1,8783x2,8809x2,97235x8
12663:4986p,4987p
12708:5041x1
12710:5047p
12712:4867x1
12721:5051
12722:5051,u
12723:5051x1
12724:5022p,5023p,5048p,5049p
12730:4867p
12732:5062x10
12733:5056,u
12734:5063x5
12735:5063x5,5067x5,5068x10,5166x10,7485x1,8829x3
12736:5067x5
12737:5481x3
12738:5059s,k
12739:5059g,5060s,k
12740:4788x1
12741:4788x1
12753:5068x5,5167x5,7484x2,8829x1
12765:5064x1
12766:5064x1
12768:5064x1
12770:5002p
12771:5083s
12775:94331x1
12780:5089s
12785:5088,k,u
12800:7646x1,7667x1,8728,97168x1,97184x1
12804:8785x6
12806:5126p,5127x1
12807:5096,u
12810:8783x2,8809x2,8947x20,9241,9242,9243
12811:9121
12812:5103g,5124x1
12813:5085p
12814:5096,k,u
12815:5097,5098,u
12822:5086x3
12829:5087x1
12840:5402x20,5408x20,5510x20,8414x20
12841:5403x10,5407x10,5509x10
12842:5123s
12843:5404x1,5406x1,5508x1
12844:5402g,5403g,5404g,5406g,5407g,5408g,5504x10,5507x10,5508g,5509g,5510g,5513x10,5517x25,5521x25,5524x25,9141,u
12845:5122x1,5125x1
12847:5127x1
12848:5127,u
12849:5127g
12884:5147x1
12885:5149x1
12886:5149x1,u
12887:5149x1,u
12888:5149x1,u
12891:5245,k,u
12894:5153x1
12896:5245x1
12897:5245x1
12898:5245x1
12899:5245x1
12900:5154x1
12906:5159p,5165,k,u
12907:5157x1,5158p
12922:5157,u
12923:5160p
12925:5088x1
12928:5163,u
12938:5166x10,5167x10,7483x2
12942:k,u
12946:5151x1
12954:5168x1
12955:5168x1
12956:5181x1
12957:5181x1
13140:5202s,k
13155:5206x5
13156:5206,u
13157:5206
13158:5128g
13159:5206g
13172:5214x1
13174:5212x10
13176:5213x1
13180:5243x5,7642x5,9556,97179x5,u
13186:5216,5229
13187:5219,5231
13188:5222,5233
13189:5225,5235
13190:5217p,5230p
13191:5220p,5232p
13192:5223p,5234p
13193:5226p,5236p
13194:5216x1,5229x1,k
13195:5219x1,5231x1,k
13196:5225x1,5235x1,k
13197:5222x1,5233x1,k
13202:5210p
13207:5242x1
13250:5262s
13251:5263x1
13289:5282,u
13313:5246x1
13320:5218x1,5221x1,5224x1,5227x1
13347:5248p,5252p,5253p
13350:5307x1
13351:5305x1,8869
13352:5306x1
13354:5227x4
13356:5221x5,5224x5
13357:5218x6
13423:8921x10
13448:5341x1,5343x1
13450:5341x1,5343x1
13451:5341x1,5343x1
13457:94318x1,u
13459:92754x3,u
13469:5342x1
13470:5344x1
13471:5341x1,5343x1
13507:5361p
13512:8994x1,u
13513:94321x1,u
13523:k,u
13536:5321,u
13542:5381x1
13545:5421x5
13546:5386x2,u
13562:5385p
13585:5461x1,5462s,5463p
13624:5464p,5465p
13626:5466x1
13702:5482x10
13703:5501x10
13724:7645x20,97186x20,u
13725:5515x1
13755:89228x10,91610x10,u
13761:5522p,5531p
13815:5534x1
13850:5541x1
13852:6146x1
13853:5544x15
13864:94354x1
13872:5545x8
13892:5561,u
13920:5582s
13935:8615,u
14046:94353x1
14047:5218x4,5221x4,5224x4,5227x4,6031x30,7642x40,7795x60,7796x20,7800x60,7801x20,7805x60,7806x20,7811x60,7812x20,7818x60,7819x20,7823x60,7824x60,7825x20,7832x20,7836x60,7837x20,9266x40,97179x40,99194x60,99199x60,99200x20
14048:5518x4,5519x4,8782x2,8808x2,9237,9238,9239,9240,95769x6
14108:94356x1
14130:94352x1
14141:94359x1
14227:8782x1,8808x1,9237,9238,9239,9240
14256:8419x1,8420x1
14338:4812,u
14339:4812x1
14341:5518x2,5519x2
14342:6032x2,8782x1,8808x1,8947x3
14344:7483x2,7484x4,7485x2,7627x6,8332x1,8333x1,8341x5,8342x5,8779x1,8807x1,8950x8,98685x2
14381:5724p
14395:5725x1
14396:5725x1
14523:5381,k,u
14529:8522,8609,u
14530:8496x30,8810x30,u
14540:5761x1
14542:5762p
14544:5726x1,5727p
14546:5763p
14547:5581,k,u
14610:5803x1,5804x1
14613:5781x1
14619:964x15,5537x15
14625:5845x1
14628:5514x1,5538x1
14644:5801,5802,k,u
14645:5801x1,5802x1,k
14646:5805s
14647:5841s
14648:5842s
14649:5843s
14650:5844s
14651:5847s
14679:5848x1
14872:5861p,5862p
15002:2932,u
15042:5901,5903,k,u
15043:5901x100,5903x100
15044:5902p,5904p,6389p,6390p
15053:94345x1
15071:94351x1
15075:94348x1
15080:94349x1
15084:94347x1
15087:94343x1
15092:94350x1
15094:94346x1
15208:6001,u
15209:5721,u
15314:5941p
15328:5942p,k
15407:8947x4,9241,9242,9243,9244,9245,9246,90854x1
15408:9244,9245,9246
15416:7628x35
15447:6022
15448:6022x1
15454:6022g,u
15564:7885x8,7941x8,8780x8,8787x8,90854x2,u
15699:5150p
15710:6002,u
15722:4492p
15736:6041,u
15750:5741x1
15766:6027,k,u
15767:6024x1,k
15785:6021x1
15788:6028p,6029p
15790:6030p
15803:6027x1
15826:6124,6129,u
15842:6127,u
15843:6127
15844:6122,u
15845:6122x1
15847:6133x1
15848:6134,u
15849:6134x8
15850:6135x1
15851:6123x12
15852:6128x5
15868:6145x1
15869:94223x1,k,u
15872:94332x1,k,u
15874:6142x10
15875:6146,u
15876:6146g
15877:28,29,u
15878:6161x1,k
15879:6162x1
15880:6163x1
15881:6161x1,k
15882:30,272
15883:30,272,u
15884:6164x1
15885:30x1,272x1
15908:6085p,u
15911:6064p,u
15913:6084p,u
15914:6061,u
15915:6087,u
15916:6088,u
15917:6062,u
15919:6083,u
15920:6082,u
15921:6063,u
15922:6101,u
15923:6102,u
15924:6142x10
15992:8778x10
15994:1193x1,7898x6,7942x6
15996:94336x1,u
15997:7341x200,7342x200
15998:6181p,6281p
16001:6185x1
16002:6185x1
16003:6185x1
16005:94291x1,u
16006:8921x1
16023:94334x1,u
16114:5441,u
16115:6261p,6285p
16189:5881p
16190:6283x1
16192:6284x1
16203:8921x4,96266x1,u
16205:6301x10
16208:6381,k,u
16209:6321p,6323p
16210:6322p,6324p
16262:6341p,6342p
16263:6343p
16282:6361p,6362p
16283:6363p,6364p
16303:23s
16304:24s
16305:2s
16306:6365p,6384p
16307:6385p,6386p
16310:6387p,6391p
16311:6388p,6392p
16312:6393x10
16313:3361x1
16314:3361x1
16332:6394x1
16333:6395,k,u
16408:824p,1918s
16581:6421x10
16602:6462x8
16603:6481,k,u
16642:6504
16643:6504
16644:6504
16645:6504,u
16646:6504,u
16647:6504,u
16648:6504,u
16649:6504,u
16650:6504,u
16651:6504,u
16652:6504,u
16653:6504,u
16654:6504,u
16655:6504,u
16656:6504,u
16662:6501p
16663:6502x1,6602x1
16742:6571x1
16743:6571x1
16744:6571x1
16745:6571x1
16746:6545,6546,6547
16762:908x1,6921x1
16763:6543x1
16764:6543x1
16765:6543x1
16782:6922s
16783:6543p
16784:6563x20
16785:6568p
16786:6569x20
16787:6570p,u
16790:6564s
16869:6582x1
16870:6583x1
16871:6584x1
16872:6585x1
16885:8249x5,98529x5
16888:6601p
16967:6607x1
16968:6607x1
16969:6607x1
16970:6607x1
16972:6621,u
16973:5247x1
16974:5247,u
16976:6621x1
16991:6622,6624,u
17008:6522s
17009:6521x1
17028:95613x5
17114:105x1,211x1
17115:6661s
17116:6662s
17117:6661,u
17118:6662p
17124:6701x1
17125:6681p
17126:6681s
17191:7046g,u
17197:6962x5,7025x5,u
17203:7604
17306:6801x1,7385x5
17309:6804
17322:6821
17326:6825x1
17327:6826x1
17328:6827x1
17329:6824
17330:6824
17331:6824
17332:6824
17333:k,u
17345:1126
17346:1126x1,6844p
17355:1124p
17422:6741x20,6781x20,7223x20,7224x20
17423:6881x1,7386x5
17502:6942x1
17503:6941x1
17504:6943x1
17522:5892x10,6985x10
17542:5893x10,6982x10
17626:7001x1,u
17642:7002x1
17643:7026x1
17662:6983x1,7043x1
17684:7028x15
17689:7027,u
17690:7163x1,u
17691:7168x1,u
17696:7029,7041,k,u
17702:7044x1
17703:7044x1
17735:6964,7061p,7062,7063p
17756:7068x10,7070x10
17757:7067,u
17758:7067x1
17760:7066p
17761:7067,u
17762:7067,u
17763:7067,u
17764:7067,u
17765:7067,u
17771:7521,7786
17781:7067p
17849:7162x1
17850:7161x1
17900:7169x1,u
17901:7170x1,u
17902:7171x1,u
17903:7172x1,u
17905:7164x1,u
17906:7165x1,u
17907:7166x1,u
17908:7167x1,u
18142:7361
18143:7362
18144:7363
18145:7364
18146:7365
18147:7366
18151:7383x1
18152:7383x1,u
18182:5517g,5521g,5524g,u
18206:7401
18207:7402
18232:94339x1,u
18240:5518x1,5519x1
18250:5525x1,7429x1,k
18253:94323x1,u
18258:5518g,5519g,94344x1,u
18261:7441x1
18299:7463x1
18329:7483g,u
18330:7484g,u
18331:7485g,u
18332:7483x1
18333:7484x1
18334:7485x1
18335:7483x1,7484x1,7485x1,7646x1,7667x1,97168x1,97184x1,98685x1
18336:1318,7703x1
18356:7498s
18357:7499s
18358:7500s
18359:7501s
18360:7502s
18361:7503s
18362:7504s
18363:7505s
18364:7506s
18401:7507s
18412:7487,7848
18422:7490s
18423:7495s
18426:7488x1,7489x1
18488:7509,u
18489:7509g,u
18492:7509x1
18501:5526
18513:7507g,7508s
18539:5526x1,u
18540:5526x1
18562:8728
18563:7521,7786
18564:7521,7786
18565:7522s
18566:7521
18587:94338x1,u
18589:7561s
18590:7563x30
18591:7564p
18597:5502,u
18598:171,u
18601:7583,u
18603:7581x15
18604:7582x5
18605:7583x1
18622:7602x1
18623:7602x1
18624:7602x1
18625:7603x1
18626:7603,u
18628:7604s
18629:k,u
18631:94340x1
18645:94337x1,u
18646:7622x1
18659:7622p,u
18662:94238x1,u
18665:7622x1
18687:7625x1
18688:7629p,u
18703:7632s
18704:7634
18705:7635
18706:7810s,7838x12
18719:7624x1
18746:7647,7666g,7669g,97185x1,u
18749:7647,u
18752:7640p,97176p,u
18753:7643p,7648p,97180p,97182p
18769:7649s
18770:7650s
18771:7651s
18775:7643x1,97182x1,97186g
18792:7644p,7647x1,97183p,97185x1
18799:7647x1
18802:7623x1,7624x1,7625x1,u
18804:7647p
18818:7631p
18819:7639p
18880:7668x1,8258x1,97169x1
18904:7003,7725,u
18922:7722x1
18946:7701x1
18947:7733x10,7734x10
18950:7704s
18956:7003x15,7725x10
18958:7721x10,7726x6
18959:7728x1
18960:7728x1
18961:7730x20
18962:7731x1
18969:7735s
18972:7738s
18987:7761s
19002:7783s
19003:7781s
19016:7785s
19017:7786
19018:7787s
19020:7732p
19023:7816x1
19025:7830x1
19033:7839x1
19034:7840x1
19036:7843,u
19064:7846x1,k
19069:7849x1
19070:7849x1
19071:7850x10
19213:8291
19228:7907s
19257:7928s
19267:7929s
19277:7927s
19322:7875,8294
19338:7905p,7926p
19423:7937s
19424:7938s
19440:8497x4,8804x4,8856x4,u
19443:7944s
19452:7945s
19482:7962
19574:8042
19575:8043
19576:8044
19579:8046
19585:8047
19586:8048
19591:8050
19592:8051
19593:8052
19598:8102
19599:8103
19600:8104
19602:8107
19603:8108
19604:8109
19606:8117
19607:8118
19608:8119
19610:8111
19611:8112
19612:8113
19614:8142
19615:8143
19616:8144
19618:8146
19619:8147
19620:8148
19698:8067,8069,8070,8072
19699:8066,8068,8071,8072
19700:8066,8070,8073,8075,8076
19701:8067,8068,8074
19702:8078
19703:8071,8075,8076
19704:8069,8079
19705:8073,8074,8077,8078
19706:8077,8079
19710:8068,8070,8076,u
19711:8066,8078,u
19712:8072,8074,u
19713:8071,8079,u
19714:8067,8069,8077,u
19715:8073,8075,u
19716:8053,8060,8062
19717:8056,8058,8063
19718:8057,8059,8061
19719:8072,8074,8078
19720:8064,8070,8076
19721:8054,8066,8068
19722:8055,8065,8075
19723:8069,8077,8079
19724:8067,8071,8073
19725:8123,8154,8155,8156,8160,8161,8162,8297,8299
19775:8234x1
19802:8183s
19803:8225x1,97066x1
19805:8221x1,97065x1
19806:8224x1,97067x1
19807:8193x40,8194x5
19850:8149,u
19851:8150,u
19880:8201
19881:8201
19931:k,u
19933:8222x10,8223x10
19973:8227s
20009:8149g
20010:8150g
20017:8153x2
20019:8232x1
20022:8236x1,k
20023:8235x10
20025:8257x1
20027:8255x4
20028:8251x10
20029:8252x6
20085:8253x1
20087:8231x6
20256:8266,8268
20310:1480s
20373:8277x8
20374:8278x3
20375:8278x3
20376:8277x8
20377:8278x3
20378:8284x8
20379:8282x1
20383:8288
20384:8301
20385:8283x1
20387:1657,u
20394:8279x1
20395:8279x1
20396:8279x1
20401:8285p
20404:8318x10,8319x10,8323x10,8324x10
20405:8287p
20407:8829x1
20422:8332g,8333g
20451:8341g,8342g
20452:8317x10,8497x4,8804x4,8856x4,u
20453:8309p
20454:8309x1
20455:8309x1
20456:8309x1
20457:8310x1
20458:8310x1
20459:8310x1
20460:8308s
20461:8308s
20463:8314p
20464:8315,u
20465:8315x1
20466:8321x1
20467:8313p
20490:8311x1
20491:8312x1
20492:8311x1
20493:8312x1
20494:8311x1
20495:8312x1
20496:8311x1
20497:8312x1
20513:8332x3,8333x3,8361x1,8362x3
20514:8341x3,8342x3,8348x1,8363x3
20515:8352x1,8364x3,9248x1
20519:8365x20
20520:8950x4,u
20549:94330x1
20558:7788,7789,7871,7872,7873,7874,7876,8290,8295,8367x3,8368x3,8371x3,8372x3,8385x3,8386x3,8388x3,8389x3,8399x3,8400x3,8401x3,8402x3,8403x3,8404x3,8405x3,8406x3,8407x3,8408x3,8426x3,8427x3,8428x3,8429x3,8430x3,8431x3,8432x3,8433x3,8434x3,8435x3
20559:8080,8367x3,8370x3,8371x3,8374x3,8384x3,8385x3,8388x3,8390x3,8391x3,8392x3,8393x3,8394x3,8395x3,8396x3,8397x3,8398x3,8436x3,8437x3,8438x3,8439x3,8440x3,8441x3,8442x3,8443x3
20560:8367x3,8369x3,8371x3,8375x3,8383x3,8385x3,8387x3,8388x3
20604:8373,u
20605:8322x1
20606:8413x2,8418x2,8422x2,8425x2
20607:8413x2,8418x2,8422x2,8425x2
20608:8413x2,8418x2,8422x2,8425x2
20610:8412x8
20611:8412x8
20612:8416p
20613:8421x10
20614:8421x4
20644:8446s
20725:9121,9122
20737:8530,8617
20741:8470s
20742:8471s
20800:8496g,8497g,8540g,8541g,8548x3,8572x4,8573x20,8574x20,8778g,8779g,8780g,8781g,8782g,8783g,8785g,8786g,8787g,8804g,8805g,8806g,8807g,8808g,8809g,8810g,8856g,9338x1
20801:8498g,8534g,8535g,8536g,8537g,8548x7,8572x4,8573x20,8574x17,8737g,8738g,8739g,8740g,9338x1
20802:8501g,8502g,8539g,8548x5,8572x7,8573x15,8574x15,8687g,8770g,8771g,8772g,8773g,8774g,8775g,8776g,8777g,9338x1
20803:8498x1
20806:8496s
20807:8497s,8856p
20810:8507x1,8731x1
20858:8558,8691,8696,8701,8702,8708
20859:8689,8690,8695,8699,8704,8709,8710
20860:8557,8692,8697,8698,8703,8707,8712
20861:8556,8693,8694,8700,8705,8706,8711
20862:8558,8691,8696,8701,8702,8708
20863:8689,8690,8695,8699,8704,8709,8710
20864:8557,8692,8697,8698,8703,8707,8712
20865:8556,8693,8694,8700,8705,8706,8711
20866:8693,8699,8712
20867:8557,8701,8710
20868:8556,8696,8705
20869:8694,8704,8706,8711
20870:8689,8702,8708
20871:8690,8695,8697,8707
20872:8692,8698,8703,8709
20873:8558,8691,8700
20884:8556,8698,8699,8700,8703
20885:8557,8689,8691,8693
20886:8558,8706,8709,8711,8712
20888:8697,8701,8702,8704
20889:8690,8692,8694,8695,8696
20890:8705,8707,8708,8710
20939:8540s
20940:8541s
20941:8501s
20942:8502s
20943:8498s
20944:8740s
20945:8537s
20946:8536s
20947:8535s
20948:8538s
20949:8575s
20951:8578
21024:8585
21027:8585
21100:8862x5,8863x1,8864x5,8865x5,8876x5,8877x5,8878x5,8879x5,8880x5,8881x5,8882x5
21111:8620
21137:8729
21138:8730
21142:8730
21143:8507x1,8508,8731x1,8732,u
21144:8481,u
21145:8481x1
21146:8735
21147:8735
21148:8735
21149:8735
21155:8484p,8485p
21158:8534x1
21160:8738x1
21161:8739x1
21165:8534s
21166:8738s
21167:8739s
21175:8743
21191:8744p
21196:8748
21197:8749
21198:8750
21199:8751
21201:8753
21202:8754
21203:8755
21204:8756
21206:8758
21207:8759
21208:8760
21209:8761
21211:8746,8762
21220:8791s
21221:8801s
21229:8579
21230:8784s
21245:8737s
21246:8770s
21247:8771s
21248:8773s
21249:8539s
21250:8772s
21251:8687s
21252:8774s
21253:8775s
21255:8776s
21256:8777s
21257:8778s
21258:8785s
21259:8779s
21260:8781s
21261:8786s
21262:8782s
21263:8780s
21264:8787s
21265:8783s
21270:8767p
21271:8788p
21277:94342x1,u
21310:8768p
21327:8769p
21340:94360x1
21363:8803p
21377:8466x5,8467x5
21378:8804s
21379:8805s
21380:8806s
21381:8809s
21382:8807s
21383:8469x5
21384:8808s
21385:8810s
21508:8538g,8573x1
21514:8829s
21515:8574x1,8829g
21545:8860p,8861p
21749:8770s
21750:8771s
21751:8536s
21829:8979x1,9024x1,u
21833:8979x1,9024x1,u
21920:8898p
21921:8897p
21925:8899p
21926:8900p
21928:8905,8906,8907,8908,8909,8910,8911,8912,84147x15,84148x15,84149x15,84150x15,84151x15,84152x15,84153x15,84154x15,97447x15
21935:8924x12
21936:8924x12
21937:8924x12
21938:8925x1
21939:8928x1
21946:8921g,8924,u
21982:8949x25
21983:8948p
21984:8966x1,8967x1,8968x1,8969x1,8970p,8989x1,8990x1,8991x1,8992x1,u
21985:8922p
21986:9015,84189p,u
21987:8961x1
21988:8961x1
21989:8961
22014:8961x1
22046:8989x1,8990x1,8991x1,8992x1,u
22047:8989x1,8990x1,8991x1,8992x1,9015,84179p,84180p,84181p,84182p,84183p,84184p,84185p,84186p,84187p,84188p,84190p,84191p,84192p,84193p,84194p,97413p,97449p,u
22048:8989x1,8990x1,8991x1,8992x1,8994p,8995x1,u
22049:8966,8989,u
22050:8967,8990,u
22051:8968,8991,u
22052:8969,8992,u
22056:8995p,8996x1,u
22057:8996g,u
22094:8970x20
22115:8929x1,8930x1,8960x1,8961x1,8962x1,8963x1,8964x1,8965x1,8966x1,8967x1,8968x1,8969x1,8977g,8978g,8985x1,8986x1,8987x1,8988x1,8989x1,8990x1,8991x1,8992x1,9032x1,u
22138:8994x40
22139:8946p
22143:8903x1,u
22145:8904x1,u
22201:5527x1
22216:9023x1
22217:9023x1
22224:8950x1
22226:8962x1,8986x1
22227:8963x1,8985x1
22228:8964x1,8987x1
22229:8965x1,8988x1
22246:94308x1
22251:94357x1
22262:8993x1
22263:8981x1
22264:8901p
22265:8902p
22338:8921x25
22381:8913,8914,8915,8916,8917,8918,8919,8920,84155x15,84156x15,84157x15,84158x15,84159x15,84160x15,84161x15,84162x15,97411x15
22382:8923p
22432:9051,u
22434:9052x8
22435:9052x8
22444:9053x1
22484:9153
22520:9120s
22525:9124
22526:9126
22527:9128
22528:9131
22529:9136
22600:9178s
22601:9179s
22602:9181s
22603:9182s
22604:9183s
22605:9184s
22606:9185s
22607:9186s
22608:9187s
22609:9188s
22610:9190s
22611:9191s
22612:9194s
22613:9195s
22614:9196s
22615:9197s
22616:9198s
22617:9200s
22618:9202s
22620:9201s
22621:9203s
22622:9204s
22623:9205s
22624:9206s
22682:9230,9232,9234,9235,9236,9237,9238,9239,9240,9241,9242,9243,9244,9245,9246,u
22708:9229
22719:9233s
22723:9247s
22727:9250s
22733:9251
22734:9251
22754:k,u
22892:9260,9261,9262,9263,9264,9265
22970:9301s
22972:9299s
22973:9302s
22974:9300s
22975:9304s
22977:9295s
23024:8507,8731
23179:9324s
23180:9325s
23181:9326s
23182:9330s
23183:9331s
23184:9332s
23250:9362x1,9364p,90789x1
190179:65593x1
190180:65593x1
190181:65597,u
190186:65603,u
190187:65604,u
190232:65610x1
190308:65602,u
190309:65602x1
191550:66281s
191605:66286s
191606:66287s
191608:66289s
191609:66290s
191610:66291s
191611:66292s
191612:66293s
191613:66294s
191614:66295s
191664:66317s
191666:66318s
202641:73193s
203754:79091s
203755:79092s
206157:76156x5
206159:76156p,u
206175:76160x1
206176:76160p,u
206344:76240p,u
206345:76240x1
207972:79094s
208185:79095s
208800:79097s
208860:79093s
209748:78088p,78089p,78090p,78092p
209778:78091x14
209779:78092x12
209800:78093p
209843:78124s
209844:78127s
209845:78142s
209846:78143s
209847:78145s
209848:78146s
209849:78147s
209850:78148s
209851:78149s
210177:79096s
210183:78261x1
210187:78270x1
210713:95885x1,u
210953:78676x1
211269:78823s
211813:79098s
211814:79090s
212748:79358s
212792:79366x1,79442p,96016p,96135x1
213127:95384s
213165:79535s
213421:95534s
213526:79677x1
213527:79677x1
213563:93176s
213565:93176s
213583:96020s
213736:79981s
215441:79939p
215468:79945s
215683:79947s
215815:79948s
215816:79949s
215817:79950s
215820:79951s
215822:79952s
215824:79953s
216610:79945s
216616:97047x1,k
216617:97047x1
216880:79731s
216956:79939x1
217161:95385s
217609:80411x1,80453p
217737:80454p
219929:81766p
219930:81766s
219962:81730s
219966:81731s
219967:81732s
219968:81733s
219969:81734s
219970:81735s
219971:81736s
219972:81737s
219973:81738s
219974:81739s
219975:81740s
219976:81741s
219977:81742s
219978:81743s
219979:81744s
219980:81745s
219981:81746s
219982:81747s
219999:81768s
220000:81769s
220001:81770s
220002:81771s
220003:81772s
220004:81773s
220005:81774s
220006:81775s
220007:81776s
220008:81777s
220009:81778s
220010:81779s
220011:81780s
220012:81781s
220013:81782s
220014:81783s
220015:81784s
220016:81785s
220017:81786s
220018:81787s
220019:81788s
220020:81789s
220021:81817s
220022:81820s
220023:81826s
220024:81830s
220025:81832s
220026:81833s
220027:81834s
220028:81835s
220029:81837s
220030:81838s
220031:81839s
220032:81850s
220033:81851s
220034:81852s
220035:81855s
220036:81856s
220037:81857s
220038:81858s
220039:81859s
220040:81860s
220041:81861s
220042:81863s
220043:81864s
220044:81865s
220045:81866s
220046:81867s
220047:81868s
220048:81870s
220049:81871s
220050:81872s
220051:81873s
220052:81874s
220166:81790x3
220167:81790x1
220168:81790x1
220169:81790x1
220213:81919x1
220214:81917x5
220216:81919p,u
220345:81947s
220346:81949s
220348:81952s
220349:81953s
220350:81954s
220352:81955s
220353:81956s
221256:93162x1,u
221257:93162x1,u
221258:93162x1,u
221259:93162x1,u
221272:82058s
221280:82057s
221289:82055s
221299:82056s
221345:82070s
221359:82084x1
221360:82084x8
221361:82084x5
221497:95599s,k
221519:82135p
221976:95555s
226526:96524s
226698:84211x5
226699:84211x5
226856:84137p,u
227285:84211
227686:84318x1
227687:84318p,u
227689:84319x1
227690:84330x1
227730:84338s
227796:95560s
227911:84377s
228132:84395s
228133:84396s
228134:84397s
228135:84398s
228136:84399s
228138:84400s
228140:84401s
228141:84402s
228695:84556s
232549:85798s
235256:86747x5
235275:86763s
235276:86762s
235277:86761s
235278:86760s
235334:86777x1
235470:86926x5
235471:86926x1
235472:86927p
235509:86812x3,u
235510:86813p
235518:86814p,k,u
235645:86925x1
235852:87283s
236631:87346x1
238057:88813x1
238244:88884x1
238245:88884x1
238246:88884x1
238345:88917x1,k,u
238347:88917x1
238385:89037x1
238449:88812p,u
238463:89001x5,91488x5
238501:89013,91608,k,u
238503:89013x5,91608x5
238507:89015x1,91611x1
238517:89038x1
239092:89340s
239609:89470p
241655:90560s
241656:90567s
243203:90813s
246213:91316x12
246680:91569x1
246683:91568p,k,u
246684:91568x10
246721:91497x1
246722:91497x1
246725:91497x1
246770:91538p,91547p
246778:91548p,u
246780:91548x1
246888:91607s
246938:91685x1
246948:94324x1,u
247238:91685p,u
247684:91698s
247805:91725x5
247813:91733x1
247816:91732x4
247817:91733x1
247818:91733x1
247824:91738x1,u
247826:91740s
247834:91741s
247839:91743x8
247857:91741s
247862:91746s
247877:91751x7
247883:91753x3
247884:91753x3,96873x3
247886:91752x1
247889:91754x6
247892:91755x12
247963:91770,u
247970:91772p,u
248001:91775x6
248002:91775x1
248003:91777x1
248004:91777x1
248765:91899s
248766:91900s
248767:91901s
248768:91902s
248770:91904s
248771:91905s
248772:91906s
248773:91907s
248930:91921p
248975:92959
249390:91500p,u
249692:92065x1
249693:92066x1
249694:92066x1
249695:92067x1
249696:92069x1
249697:92069x1
249698:92070s
250065:92433x6,97119x6,u
250725:92009p
250773:92343x10,92344x10
250775:92011x5
251270:92415s
251520:92415s
251522:92415s,95161p
251641:93759x2
251780:92446p,u
251781:92446x1
251900:92454s
251918:92473x6
251941:92479p
251961:92458x1,92459p,96984x1,97287p
251983:92456x1
252661:92550p
252665:92470x1
252670:92515p
252760:92551
253152:92579p,92701p
253239:92335x1
253247:86585p,u
253249:91794x1
253341:92609x9,95027x9
253591:92682
253595:92683x5
253596:92685
253597:92684x7
253666:92683p,u
253710:92706x1
253711:92707s
254378:92741x8
254392:92743x1
254432:92811x5,92812x5,92847,93224x5,93225x5
254545:92742p,u
254546:92742x1
254547:92742x1
254548:92744x7
254552:92751p
254553:92752p,92753p,u
254584:92840p
254663:92844x426
254676:92747x8
254692:92858x1
254695:91877s
254840:92847x3
254841:92847x3
254842:92873x426
254870:92873,u
254871:93927
254877:92878x1
255007:92909x14,92911x8
255010:92909x5
255155:92910s
255403:92894,u
255656:96010x1
255657:96010x1
255658:92834x10
255662:96018x1
255667:96018
255875:93037x1
255878:93044x3
255941:93041p
255945:93041x1
256057:93045p
256892:93129x6
257107:92850
257126:93163s
257128:93160
257215:93173s
257517:93196,u
257685:93226,93227,94872,94873
257808:93197p
257809:93269p
257941:93317x6
257942:93318p
257945:93319p
258296:93404x1,u
258323:93406x4
258530:93430x1
258661:93062,u
258734:93450
258735:93450x1
258771:93165p,93459p
258772:93552x15
258774:93465x1
259226:93546x10
259229:93546
259268:93547p
259461:93568s
259893:93574s
260176:95568x10
260237:93604x1,93606p
260244:93606x1
260245:93606,u
260247:93609s
260347:93644s
260452:93663x1
260518:93678p
262640:93787x6
262802:93825x12
262803:93834x6
262816:93833x5
262818:93831x30
262917:93862
263028:93827x16
263029:93830,u
263030:93830x1
263227:93407x18
263415:93927
263418:93927
263439:93925x8
263491:93948p
263493:93951
263930:93971s
263931:95147p
263972:93788x10
263973:93976p
263993:94003p
264011:94004s
264012:94212s
264013:94213s
264014:94214s
264015:94215s
264016:94216s
264017:94217s
264018:94218s
264019:94219s
264020:94220s
264021:94221s
264022:94222s
264023:94223s,k
264024:94224s
264025:94225s
264026:94226s
264027:94227s
264028:94228s
264029:94229s
264030:94230s
264031:94231s
264032:94232s
264033:94233s
264034:94234s
264035:94235s
264036:94236s
264037:94237s
264038:94238s
264039:94239s
264040:94240s
264041:94241s
264042:94242s
264043:94243s
264044:94244s
264045:94245s
264046:94246s
264047:94247s
264048:94248s
264049:94249s
264050:94250s
264051:94251s
264052:94252s
264053:94253s
264054:94254s
264055:94255s
264056:94256s
264057:94257s
264058:94258s
264059:94259s
264060:94260s
264061:94261s
264062:94262s
264063:94263s
264064:94264s
264065:94265s
264066:94266s
264067:94267s
264068:94268s
264069:94269s
264070:94270s
264071:94271s
264072:94272s
264073:94273s
264074:94274s
264075:94275s
264076:94276s
264077:94277s
264078:94278s
264079:94279s
264080:94280s
264081:94281s
264082:94282s
264083:94283s
264084:94284s
264085:94285s
264086:94286s
264087:94287s
264088:94288s
264089:94289s
264090:94290s
264091:94291s
264092:94292s
264093:94293s
264094:94294s
264095:94295s
264096:94296s
264097:94297s
264098:94298s
264099:94299s
264100:94300s
264101:94301s
264102:94302s
264103:94303s
264104:94304s
264105:94305s
264106:94306s
264107:94307s
264108:94308s
264109:94309s
264110:94310s
264111:94311s
264112:94312s
264113:94313s
264114:94314s
264115:94315s
264116:94316s
264117:94317s
264118:94318s
264119:94319s
264120:94320s
264121:94321s
264122:94322s
264123:94323s
264124:94324s
264125:94325s
264126:94326s
264127:94327s
264128:94328s
264129:94329s
264130:94330s
264131:94331s
264132:94332s,k
264133:94333s
264134:94334s
264135:94335s
264136:94336s
264137:94337s
264138:94338s
264139:94339s
264140:94340s
264141:94341s
264142:94342s
264143:94343s
264144:94344s
264145:94345s
264146:94346s
264147:94347s
264148:94348s
264149:94349s
264150:94350s
264151:94351s
264152:94352s
264153:94353s
264154:94354s
264155:94355s
264156:94356s
264157:94357s
264158:94358s
264159:94359s
264160:94360s
264163:94013p,u
264356:94373
264360:94399x5
264361:94399x5
264693:94440x1
265065:94480p
265066:94481p,u
265105:94485
265140:94486p
265141:94487p
265357:94533x1,94679x1
265358:94535x40
265475:94488p
265476:94490s
265732:94497p,u
265734:94497
265738:94617x1
265745:94680x3
265747:94499p,u
265748:94499
265750:95418p,95420p,95427x1,95562x1
265751:95427x1,95562x1
265772:94500p,u
265773:94500
265782:94491p
265806:94734x12
265808:94734x8
265810:94737p
265821:94748,94888,k,u
265837:94768x1,94890x1,94891p,94894p
266148:94829x5,k,u
266156:94842x4
266157:94842x4
266158:94792p,u
266161:94843p,k,u
266251:94858x1
266252:94858x1
266253:94863p,u
266254:94864p,u
266424:94879x5
266425:94881x25
266426:94884p
266427:94885s
266428:94892p,94893p
266433:94896x8
266434:94897x1
266884:94923x1
266888:94925x8,96109x6
266889:94926s
266891:94929p
266897:94931x8
267073:94961x20
267079:90647p,92169x1,92833p,u
267086:94968x1,94982x1
267091:94975x15
267104:94972x1,94984x1
267137:94973s
267138:94980s
267178:94618p
267223:94615x1
267234:94983x8
267244:94999p
267256:94887p
267263:94928p
267266:94842x8
267272:94978p,u
267289:93759x6
267298:94979p,u
267361:95036x1
267412:91862x1,k,u
267413:95041x7
267414:95212x6
267415:95214x16
267416:95217x4
267454:95036x1
268035:94997p
268036:94998p
268192:95111p
268298:95006x1,u
268341:95120x1
268344:95121x12
268345:95121x6
268346:95123x5
268359:95126p
268421:95148p
268484:95140x1
268505:95165p,k,u
268506:95124x1
268507:95107x1
268516:95181p
268518:95250x1,97289p
268520:95124,k,u
268521:95163p,u
268535:95195s
268536:95156x3
268540:95195x10
268548:95213s
268573:92591x1,92592x1
268579:95189s
268580:92421x25
268581:95882x1
268582:79366p,96135p,k,u
268586:95254x1
268605:95356s
268606:95357s
268607:95358s
268608:95359s
268609:95360s
268610:95361s
268632:95261x15
268633:95267x1
268646:94907p,u
268647:95267p,k,u
268664:95261x8
268705:95278p
268796:95288x8
268801:95314
268805:95472p
268810:95326x1,95327p
268811:95296p,95383p
268812:95328s
268816:95330p
268824:95293p
268825:95331s
268990:95319x1
268997:92147x18
268998:91883x1
269000:95198p,u
269233:95419s
269244:92011x5
269246:92011x5
269257:95425x1
269351:95433x1
269715:95494
269718:95495p
269719:95507
269777:95503s
269920:95569x12
269944:93747p,u
269990:95642p,u
269997:95615p,k,u
269998:95611p,u
270151:95621
270180:95646x1
270298:95771g,u
270302:96130
270305:95773x10
270308:95775x1,95787x1
270309:95775x1,95787x1
270310:95775x1,95787x1
270311:95775x1,95787x1
270333:95789x10
270339:95798p
270340:95786p
270343:95788x5
270435:91317x1
270436:95803p
270865:95810s
270866:95664s
270887:95819s
270888:95816s
270896:95816p,95819p,u
270897:95816x1,95819x1
270901:95809p
271100:95697x4
271220:92960x6
271343:95884s
271350:95883x1
271425:95912x1
271431:95561x6
271432:95913x3
271611:95934x1
271612:95935s
271613:95936s
271620:95943x1
271629:95951,u
271630:95951x20
271639:95955p,u
271650:95988x3
271653:95988x1
271654:95988x1
271657:95988x1
271770:95925,u
271771:95926x1
271776:96108x4
271777:95983p,96103p
271778:95984x1,96104x1
271779:95986p,96105p,u
271793:96107x6
271822:95957p
271823:95975x20
271828:95991x1,95992x1
271870:95993s
271872:95999x1
271877:96009x10
271879:96003,u
271882:96018,u
271892:95183x10,96027x10
271894:95928x1
271898:95928x1
271902:95928x1
271912:95928x1
271972:95790x15
271992:96060,u
272004:96063x8
272017:96075x1
272018:96075x1
272019:96075x1
272020:96076x1
272021:96076x1
272022:96076x1
272023:96087x1
272024:96087x1
272025:96087
272026:96088x1
272027:96088x1
272028:96088x1
272126:96082p,u
272190:96126x1,k
272313:93161p
272314:95419s
272319:96135s
272448:95036x1
272925:92612p,95006x1
272936:91698x1,k
272973:92317x1
272974:92500x1
272977:94479p,96796p
273001:96241x5
273008:95380x8
273015:96241p,u
273050:96246x5,97327x5
273164:96252x8
273169:96800x1
273181:96260x3
273290:95378x1
273291:95378x1
273292:95378x1
273296:96435,u
273304:96262x10
273322:90865x8
273323:95316,u
273642:90702x1
273658:96294s
273659:96294p
273772:93422x1
273798:94832p
273800:96077p
273801:96302,u
273845:96131p,96321p
273852:92644p
273857:96303,u
273883:96332x1,96381x1
274028:96334x8
274029:96335x1,k
274041:96376x1,96377x1,96379x1
274044:79358x5,79361x5
274045:79358x5,79361x5
274046:79358x5,79361x5
274047:79358x5,79361x5
274077:96337p
274151:93444,u
274162:93444x1,96301
274163:96301x1
274268:96391s
274286:96393x1
274287:92017x5
274288:92017x3
274289:96403x8
274373:95273,u
274396:95317x12
274411:92591p,92592p,u
274412:95319x8
274414:95379p,u
274463:79360x1,96264x1
274483:79358p,79361p
274586:92014x9
274617:92702x1
274725:96529p
274776:92908s
274795:92101p,92102p,93510p,93551p,93567p,96550p,96561p,u
274800:96558g,96561s
274895:98887x3,98888x3,98889x3,98890x3,98891x3,98892x3,98893x3,98894x3,98895x3,98896x3,98897x3,98898x3,98899x3,98900x3,98901x3,98902x3
274949:91794x3
274958:96601x1
274964:96602x5,96603x10,98476x5,98477x10
274966:96609x10
274971:95982x10,u
274975:95426x8
274979:96616x12
274981:95066p
275019:96628p,96659p
275022:96630p,96652p
275443:95216x1
275482:96781x1
275521:95204s
275635:96782x1
275636:96782x1
275646:96676p
275706:96784p,96785p,96786x1,u
275709:96785x1
275713:96822x1
275716:96822x1
275717:96822x1
275718:96825x8
275719:96874x5
275720:96875x5
275722:96876s
275723:96877s
275724:96873x3
275730:96603p,u
275851:96898x12
275882:96786x1
275903:92020p
275927:96957x20
275957:96971p,u
275958:96971x8
275985:97267s
275991:96979x1,u
275994:95315p
275996:96987x1
275997:96988x6
275998:96991p
276064:96998p,96999p
276065:95144p
276066:95059p,95062p
276067:93443p,94841p,94895p,94930p
276068:95219p
276070:97003x1,97005x1
276087:96992x30
276088:96992x6
276099:97001p,97006p,97007p
276100:97009x12
276101:95988p
276145:97010x1,u
276235:97049x8
276561:k,u
276614:97177p
276782:84213,u
276783:97185x1
276784:97185x1,u
276785:97185p
276890:96772x1
276893:97173x1,97198x1
276894:96774x1,97130x1
276916:96773x1,97196x1
277112:96770x1,96775x1
277119:97220p
277128:97223x1
277129:97197x1
277135:97225x8
277140:96776x1
277153:96266x1
277154:96265s
277158:97234p
277190:97236s
277194:97237x1
277195:97237x1
277196:97237x1
277197:97237x1
277198:97222,u
277199:95805
277277:95774
277278:97242x2
277279:97242x4
277284:97249p
277329:97257p,u
277331:97253x5
277505:97263p
277507:92458p,96984p,k,u
277566:97275p
277653:97279x6
277661:97281s
277665:97282x5
277915:86574p
277917:86574
277936:86576x15
277952:97326x8
277953:97328x8
277957:97329x1,k
277958:86577x8
277959:86577x10
277972:97378x1
277973:86611p,86612p
277974:97332p
277976:97277x1
277986:97420x5
278049:86613s
278051:86614p
278078:97485x1,u
278079:97485,u
278080:97485,u
278081:97485,u
278083:97485,u
278091:97490x1
278097:97404x1
278098:97404x1
278186:97530x1
278191:97534x7
278194:97536p,u
278201:97538x30
278225:97539x12
278242:97558x8
278243:97558x6
278244:97558x3
278265:97583x1,u
278398:86613x6
278402:97617x8
278403:97617x1
278404:97617x1
278462:92519x1
278515:97663x1
278543:92872p,u
278744:97821s
278836:97883p
278868:97884x1
279020:97891p
279045:97914p
279048:97926p
279082:97977x4
279171:86615x1
279186:97985x1
279225:86616x12
279229:86620x6
279274:98027p
279275:98028s
279279:98042
279291:98046p
279331:98065p
279378:98067,u
279379:86667x1
279380:86667,u
279383:98069x8
279385:98072x8
279386:98059p,u
279389:98071x1
279390:98071p,u
279394:98094p
279395:98095p,u
279415:8961x1
279469:92434p,93680x1,k
279472:98155x5
279481:98156p
279505:86757x6
279507:86757x4
279589:98189p
279591:86758x1
279595:98190p
279598:98191p
279601:98192x8
279821:98197x6
279822:98197x30
279913:98203x1
279915:98208
279924:98209p
279934:98215x20
279935:91775p
279937:86784p
279991:86784
279993:98216,k
279996:98216p,u
280042:98223p
280087:87288x6
280092:98231x10
280099:98240p
280103:98245x10
280132:98246x12
280179:98247s
280180:98248s
280181:87295x10
280203:98233x1
280319:98282x1
280330:98283x1
280331:98283x1,u
280369:98293x30
280375:98298x6
280390:87451s
280392:98300p
280394:98310p,u
280395:98310x1
280396:98310x1
280397:98310x1
280398:98310x1
280403:98313p
280413:98321x8
280417:87492x1
280426:98326x1
280430:98323g
280438:97288s
280459:87494s
280502:98342x1,98396x1,98404x1
280504:8152p
280608:88809x12
280610:88809x1
280679:98342x1,98396x1,98404x1
280680:98342x1,98396x1,98404x1
280686:87760
280806:88756x3
280831:98392x1
280832:98392x1
280834:98392x1
280839:98387
280841:98387x8
280911:98407x5
281023:98403x1
281030:98423s
281031:98424s
281035:98424x1
281036:98424x1
281037:98424x1
281038:98025x1
281046:96139x1
281048:98427x1,k
281052:95986x1,96105x1
281139:98435p
281142:96138s
281143:96137s
281145:79363s
281147:79362s
281228:96084x1
281229:96084p,u
281240:98459p
281241:92859x5,98462x5
281242:92859x5,98462x5
281243:98461p
281330:98471s
281331:98472s
281371:98477p,u
281629:98468s
282028:91923x1
282065:98545p
282338:98574p
282346:98575p
282380:98576p
282400:98581p
282416:92481g
282418:92484p
282419:92532p
282420:92485p
282421:92482p
282422:92483p
282423:98601p
283389:79677p
284146:88757x1
284150:88757x1
284151:88758p
284705:88757x1
284844:95682x1
284845:98815x4
285356:93963
285357:93739p
285808:98969x1,98970x1,98974x1
285868:98969x1,98970x1,98974x1
285872:98979x1,98981x1,99004x1
285873:98979x1,98981x1,99004x1
285949:99008x1,99010x1,99015x1
285951:99019x1,99020x1,99025x1
285952:99019x1,99020x1,99025x1
285953:99027x1,99030x1,99033x1
285960:99036x1,99039x1,99042x1
285962:99036x1,99039x1,99042x1
285963:99043s
286008:99051x9
286009:99052x1
286010:99049x1
286011:99049x1
286012:99049x1
286017:99050x6
286069:99073p
286075:99080
286104:99081p,99101p
286176:99134,u
286200:99141
286201:99141
286202:99141
286204:99142x5
286205:99127x7
286209:99143x6
286214:99130x18
286215:99130x6
286259:99152x6
286269:99153x1
286325:99161x1
286326:99156x1
286339:99159x14
286355:99158p
286358:99162x1
286359:99162x1
286360:99162x1
286415:99187x1
286647:99257x1
286648:99258,u
287505:99411,u
287958:98823p
287959:98824p
287992:95599p,k
]==],
}
