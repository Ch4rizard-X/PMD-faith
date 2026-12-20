# Changelog

Patch notes for every version of the engine, newest first. Version numbers match the Android builds.
Everything listed here is code; the game's graphics, music and data are built from your own ROMs (see [SETUP.md](SETUP.md)).

## v0.8.61 (20 Dec 2026)

- **Pokédex: regional forms are their own entries**, right after their normal form (Vulpix, Alolan Vulpix, Ninetales ...), with their own sightings, recruit count and where they appear. Before, they counted as their normal species, like Mega forms. Regional forms seen before this update show as unseen until met again; recruited ones count at once.
- **Fix: Paldean Tauros and Paldean Wooper counted as Primal forms** (any form starting with "P"), so they were left out when Mega Evolution was switched off.

## v0.8.60 (14 Dec 2026)

- **Fix: some Pokémon could only be met where they can't be recruited.** The step that spreads the Pokémon past Red over the dungeons now follows the game's own recruit rule: every one also gets a floor in a dungeon where it can join (Blipbug, Grafaiai, Vullaby, Raboot, Yungoos, Cherrim and Galarian Darumaka had none), and legendaries, Ultra Beasts and Paradox Pokémon only spawn where they can be recruited. They can still appear in the challenge dungeons (Zero Isles, Destiny Tower, Purity Forest ...). Data change: needs a rebuild of the game files.
- **Teeter Dance** (remake change): Red confuses every Pokémon on the floor, and its AI dances whenever anyone on the floor isn't confused, so floors with a dancer stayed confused. It now hits the dancer's room, and a wild Pokémon only uses it when one of your team there isn't confused yet.
- **Fix: a boss that joins ends its Explorers of Sky boss floor** (the Regis in Aegis Cave), as beating it does; before, the floor only went on once every boss had fainted.
- **Fix: Weavile Fig / Mime Jr. Fig from a mission reward** now become the statue outside the base, as in Red (sub_801B60C; a second one pays 1,000 Poké, and a figure whose statue stands is rerolled). Figures a mission put in the Toolbox or storage become their statues when the save loads.
- **Fix: the Pokédex's By dungeon page** lists the Red dungeons opened through Red's rescue list (Joyous Tower, Waterfall Pond ...).
- **Recruitment search** scrolls, 8 names at a time, as in Red (dungeon_menu_recruitment.c), instead of running off the window.
- **Fix: the turn grid and facing arrow** stayed on screen after letting go of the turn key.
- **README:** v0.8.60 download links for the Windows exe and the Android APK, and the regional forms, extra starters and 2-player.

## v0.8.59 (4 Dec 2026)

- **New: regional forms.** The 54 Alolan, Galarian, Hisuian and Paldean forms that SpriteCollab has a sprite for, each with its own types, base stats, abilities and level-up moves (main-series data), sprites and portraits. They spawn in dungeons that fit their type, near their normal form's level (Alolan Vulpix and Sandshrew in Frosty Forest, Hisuian Growlithe on Mt. Blaze, Galarian Corsola in Stormy Sea ...); the Galarian birds are rare. Each lives in the Friend Area whose residents fit its type. Regional lines evolve into their own forms (Alolan Vulpix + Ice Stone: Alolan Ninetales), and the evolutions the main series gives only a regional form (Perrserker, Sirfetch'd, Cursola, Obstagoon, Runerigus, Overqwil, Sneasler, Clodsire) now come from it. Not in Red or Explorers (the remake's own). New data step `tools/data/gen_regional.py`; it needs a rebuild of the game files (the "eos" and "sprites" steps; `SPRITES_ADD=1` adds just the new sprites to an existing build).
- **More starters when you choose yourself.** After Red's 16: the starters Explorers of Sky adds (its own starter table: Vulpix, Phanpy, Turtwig, Chimchar, Piplup, Shinx, Riolu, Munchlax), the pseudo-legendary first stages (Dratini, Larvitar, Bagon, Beldum, Gible) and Alolan Vulpix, Alolan Meowth and Galarian Meowth. The personality quiz stays Red's. A hero or partner that isn't a Red starter gets the base look and speech style of the first Red starter with its type (Red's default when none has it). Their Friend Areas open with them, like the starters'.
- **Fix: Munchlax was Red's leftover slot** (Psychic, Pressure, no moves). It now has its main-series data (Normal; Pickup / Thick Fat, Gluttony hidden), also on game data built before this.
- **2-player:**
  - Player 2's Pokémon has a blue marker under it (Red's team marker, recoloured).
  - **Follow mode** (Game Options > Dungeon, on by default): while no foe is within 3 tiles, player 2's Pokémon follows the leader by itself; player 2 is asked again once one is close.
  - **Idle hand-off** (Game Options > Dungeon: Off / 5 / 10 / 20 s, 10 by default): an unanswered player-2 turn is played by the partner's AI.
  - **Drop in / out:** player 2 clicks L3 + R3 to leave (the AI plays) or rejoin.
  - **Choose players** (Controls): player 1, then player 2, presses a button. Start + Select on either controller swaps them.
  - **Player 2's own buttons** (Controls > Player 2 controller), and a **Nintendo layout** switch (A/B and X/Y swapped) for each player.
  - The player-2 turn text reads "P2: <name>" in the game's own text style (it was gold on the yellow floors).

## v0.8.58 (4 Dec 2026)

- **Fix: controllers did nothing on Android TV (only the TV remote worked).** The game's controller buttons were set up for the first controller only. On a PC that's your controller, but on an Android TV the remote counts as the first one, so a paired PS5 or Switch Pro controller was ignored. The buttons now work from every controller.
- **2-player: the TV remote no longer counts as a controller.** Player 1 and player 2 are the first two controllers actually played (a stick, X / Y, a shoulder button, Start or Select), so a remote with only a D-pad, OK and Back never becomes player 2.

## v0.8.57 (4 Dec 2026)

- **New option: change the partner any time** (Game Options > Dungeon > "Change partner any time", off by default). Before the ending, Red keeps the hero and the partner on the team; with this on, the partner can Stand By like anyone else, so 2-player can pick who player 2 plays. The partner waits in its Friend Area and rejoins from there. In dungeons the story rule ("if the hero or partner faints, the expedition ends") still follows the hero and the partner themselves, not whoever sits in the second slot. Not in Red (the remake's own option).
- **Fix: the hero's and partner's Friend Areas weren't owned from the start.** In Red, creating the hero and the partner opens their own Friend Areas (pokemon.c). New games now do the same, and older saves get them when they load.

## v0.8.56 (4 Dec 2026)

- **Fix (controller): the launcher's Difficulty page couldn't reach the right column of sliders.** Left/Right change a slider's value, so there was no way to step across. Up/Down now walk down the left column and carry on into the right one (and back up the same way).

## v0.8.55 (3 Dec 2026)

- **New: same-screen 2-player.** With a second controller connected, player 2 plays the partner: after the leader's turn the game waits for player 2 ("Player 2's turn" shows at the top), who walks, attacks, picks a move or opens the menu (items, map and the rest) exactly as player 1 does, and the camera follows whoever's turn it is. Controller 1 (and the keyboard / touch screen) plays the leader, controller 2 the partner; neither can play the other's turn. Game Options > Dungeon > "2-player (2nd controller)" (on by default; it only does something with two controllers). Autoplay plays alone. Not in Red (the remake's own feature).
- **Android build settings:** the APK now also includes 32-bit ARM and shows on the Android TV home screen (for TVs and boxes such as Xiaomi's), from the next APK build.

## v0.8.54 (3 Dec 2026)

- **Fix: Celebi wasn't on Purity Forest 99F.** Red's scene there removes Celebi only if you already have it or it can't join (CanEntityBeRecruited); that check wasn't converted, read as "can't join", so Celebi was always removed. It now checks as Red does (Celebi isn't yours yet, it may join, and the team has room). The scene's Yes/No choice was also missing from the scene data and is back, as in Red: "Allow Celebi to join the team?" Yes: Celebi joins. No: "Are you sure? You're sure you won't accept it?" (Reconsider / Refuse).
- **Fix: Nidoran♀ and Nidoran♂ showed a missing-character box instead of ♀ / ♂.** Red's font has both symbols, but the game's font file only listed them under private codes. They're now also under the real ♀ / ♂ characters: the font tool adds them for new setups, and the game adds them to the font from older setups when it loads it.
- **Fix: the Pokédex's "This dungeon" list showed fewer Pokémon than "By dungeon"** in Explorers of Sky dungeons made of several parts (Steam Cave, Upper Steam Cave and Steam Cave Peak are one trip). Both now list the whole trip.

## v0.8.53 (3 Dec 2026)

- **Fix (touch): tapping a dungeon in the Explorers of Sky list did nothing.** The list has several pages, and a tap on a paged list was read as an options row (the tap turned the page instead of choosing). A tap now enters the dungeon, and swiping left/right turns the page. Makuhita Dojo's course list had the same problem and is fixed too.
- **Launcher: a "Monster Houses" slider** (0-300%, normal 100%) with the other difficulty sliders. It scales each floor's Monster House chance from Red's data (at most 100%); 0% means no Monster Houses.

## v0.8.52 (2 Dec 2026)

- **Fix: the Deoxys on Meteor Cave floors 1-19 can't be recruited.** As in Red, a Pokémon that is (or looks like) one of Deoxys's Attack, Defense or Speed Formes never joins; this now covers the forme look a plain Deoxys gets there with game data built before v0.8.46, which could be recruited at high levels. Its recruit rate shows as can't join. The 20F boss (Normal Forme) is unchanged.

## v0.8.51 (2 Dec 2026)

- **Fix: one-hit KO moves work.** Fissure, Horn Drill, Guillotine and Sheer Cold did a weak normal hit, so the target survived and its Counter or Mirror Coat returned the damage. As in Red, they now deal 9999 damage when they hit (the accuracy roll still counts): the target faints, so nothing is reflected. They have no effect on a type that is immune to them (Normal and Fighting vs an unexposed Ghost included), Fissure misses a Levitate Pokémon, and Sturdy blocks them.
- **Fix: Transform works.** As in Red, the user takes the look of a random Pokémon from the floor's list for 127 turns ("appearance returned to normal" when it ends, or on the next floor). Only the look changes; its own moves, stats and type stay. The move's PP drops to 0, and it can't be used in boss rooms. Transforming into one of Deoxys's formes also gives that forme's stat changes, as in Red.
- **Fix: a Friend Area Pokémon's Moves showed a party member's moves.** It now shows its own.
- **Autoplay:**
  - On Meteor Cave's hidden-stairs floors, Autoplay no longer waits in place once the floor is explored: it keeps patrolling the rooms until it finds and beats the Deoxys.
  - Stairs mode now picks up items it has seen within 5 tiles on its way to the stairs.

## v0.8.50 (2 Dec 2026)

- **Nine more move animations,** built from Explorers of Sky's and Red's effects (scripts/core/own_moves.gd): V-create, Fusion Flare and Fusion Bolt (the signature moves of Victini, Reshiram and Zekrom), Flying Press, Belch, Rototiller, Noble Roar, Parabolic Charge, and Petal Blizzard (Petal Dance's petals inside Hurricane's tornado, with Tailwind's gust).

## v0.8.49 (2 Dec 2026)

- README: links straight to the MD-Recomp exe download (MD-Recomp-0.8.45.exe; it updates itself to the newest version).
- Blue Flare, Reshiram's signature move, gets its own animation: Sacred Fire, Will-O-Wisp's flames, then Magma Storm, a wisp burst and Flare Blitz's blast together on the target.

## v0.8.48 (2 Dec 2026)

- **30 more moves made after Explorers of Sky get their own animations,** built from Explorers of Sky's and Red's effects, often mixed (scripts/core/own_moves.gd): Electro Ball, Round, Clear Smog, Stored Power, Heal Pulse, Shift Gear, Circle Throw, Retaliate, Final Gambit, Inferno, Frost Breath, Electroweb, Drill Run, Horn Leech, Heat Crash, Razor Shell, Cotton Guard, Night Daze, Leaf Tornado (the tornado and the leaves together), Psystrike (ends in a physical hit, like Psyshock), Tail Slap, Gear Grind, Searing Shot, Techno Blast, Relic Song, Secret Sword, Glaciate, Fiery Dance, Icicle Crash, and Bolt Strike, Zekrom's signature move, with a long charge-up and a big electric finale on the target.
- Low Sweep's animation now kicks at the target's feet with Bulldoze's ground shake.
- Vise Grip (the newer spelling) plays Vice Grip's animation.

## v0.8.47 (1 Dec 2026)

- **Fix: Meteor Cave's stairs could stay hidden for good.** The stairs only came back when one of Deoxys's formes was beaten, but game data built before v0.8.46 lists plain Deoxys in Meteor Cave, so there was no forme to beat. Now a plain Deoxys on Meteor Cave floors 1-19 also takes the Attack, Defense or Speed Forme (a third each, as Red's list has them), as a look on the Normal Forme with the forme's stat changes, so beating it opens the stairs. With new data (a new setup), the formes are their own Pokémon as before.
- **Flame Burst splashes, not Incinerate.** The splash range (the foe in front and the foes next to it) and the burst with its ring of embers move to Flame Burst, as in the main games, where Flame Burst's flames hit the Pokémon around its target. Incinerate goes back to its earlier range and gets a plain flame burst.
- New move animations, built from Explorers of Sky's and Red's effects: Psyshock (psychic rings, then Zen Headbutt's hit, since it deals physical damage), Venoshock, Autotomize, Storm Throw, Sludge Wave, Coil and Low Sweep.

## v0.8.46 (1 Dec 2026)

- **Fix: Meteor Cave no longer fills up with Deoxys.** Red's data gives Meteor Cave an enemy density of 255, since in Red its only Pokémon is the floor's one Deoxys, so a floor tried to place up to 255 Pokémon. Now:
  - **Red's limit on wild Pokémon applies everywhere:** each wild Pokémon takes its body size (1, 2 or 4) out of 16 units, and no more can appear once they're used up (sub_804550C). The remake's Hard mode keeps its limit of 20.
  - **Meteor Cave gets a normal amount of Pokémon:** a density of 6, the same as Red's dungeons with the same levels (Desert Region, Southern Cavern).
  - **One Deoxys per floor,** as in Red (sub_806AA0C). Once it has appeared, the floor's other spawns pick from the other Pokémon.
- **Deoxys's Attack, Defense and Speed Formes,** with their Red Rescue Team data (takes a new setup, Change ROMs):
  - Meteor Cave floors 1-19 have one of the three formes, picked at random (Lv35). The 20F boss stays the Normal Forme.
  - **The stairs stay hidden until the forme is beaten.** Stepping on their spot says "It's impossible to go down the stairs now!"; beating the forme says "Deoxys was a mirage! A set of stairs appeared!".
  - Attack Forme: attack +2 stages, defense -2. Defense Forme: attack -2, defense +2. Speed Forme: attack and defense -2, and one extra speed level.
  - Each forme has its own Red moves (for example Swift, Agility and Extremespeed for the Speed Forme) and can't be recruited.
  - Wild formes are drawn see-through, as in Red.
  - A Deoxys on your team takes a random forme each floor in every dungeon, as in Red.
  - The formes' sprites and portraits come from PMD Sprite Collab (Chunsoft's art).
- **New move animations** for moves made after Explorers of Sky, built from Explorers of Sky's and Red's effects (scripts/core/own_moves.gd): Hone Claws, Baby-Doll Eyes, Smack Down (Red's effects), Heavy Slam, Play Nice and Incinerate.
- **Incinerate hits the foe in front and the foes standing next to it,** with a burst on the target and a ring of embers around it. The move's info shows the range as "Foe in front and foes next to it". (Moved to Flame Burst in v0.8.47.)

## v0.8.45 (1 Dec 2026)

- **Everything from Explorers Remixed has been removed.** Its ROM is no longer used or asked for, and nothing in the game comes from it anymore: dungeons, items, abilities, move numbers, move animations, Move Growth and the Swap Shop now come from vanilla Explorers of Sky, Rescue Team DX or the remake's own code. The notes below list each part.
- README: the numbers table counts the hidden abilities (257 abilities) and 908 exclusive items, and the feature list describes the abilities.
- Removed Wyrmweave, a made-up Remixed ability no Pokémon has anymore.
- **Fix: Triage and Prankster now work on healing moves.** Their "used twice for one PP" rule only reached moves with side effects, so Recover, Roost, Synthesis and the other healing moves healed once. Now they heal twice. Prankster follows Gates to Infinity (status moves work twice) and Rescue Team DX (no effect on Dark types), as before.
- **The Explorers Remixed ROM is no longer needed.** Setup asks for Red Rescue Team and, optionally, the normal Explorers of Sky ROM, and nothing else. This covers MD-Recomp's first-launch screen, the Windows setup script (SETUP_STEP2) and build_config.json. An older build_config.json that still names a Remixed ROM keeps working; that line is ignored. Everything the game took from Remixed now comes from vanilla Explorers of Sky, Rescue Team DX or the remake's own code.
- **Move numbers for the Explorers of Sky moves come from vanilla Explorers of Sky** (tools/fx/build_data.py) instead of Remixed's move table. They're the same for every move the game uses except Dark Void, which gets vanilla's accuracy back.
- The build no longer copies Remixed's abilities into the Pokémon data. Every Pokémon's abilities already came from the remake's own list (scripts/core/own_abilities.gd).
- The launcher's Abilities and Move data options say "Explorers of Sky" instead of "Remixed", and Move Growth can be switched on in Red-only builds too, since it needs no Explorers of Sky data.
- **Move animations come only from vanilla Explorers of Sky** (tools/fx/build_moves.py; takes a new setup, Change ROMs). They used to be read from Explorers Remixed's copy of the animation table. Hyper Voice, Beat Up and Pounce now have their animations in the remake's own code (scripts/core/own_moves.gd), like the newer moves. Every move looks the same as before.
- **Explorers of Sky items now come from vanilla Explorers of Sky instead of Explorers Remixed** (tools/data/gen_eos_items.py; takes a new setup, Change ROMs). Names, prices, descriptions and effects are vanilla's.
  - **64 of vanilla's items are back**, ones Remixed had replaced or blanked out: Frozen Rock, TM Payback, A-Stone and B-Stone, and 60 Gen 1–4 exclusive items such as the Kakuna Scarf, Diglett Hat, Electro-Bow and Castform's Cast-Dew, Cast-Card and Cloud Rock.
  - **Remixed's own items are gone:** Cloud Nine Band, Solar Ribbon, Fairy Gummi, TM Throat Chop, and the exclusive items it gave newer Pokémon (Lillie's Bag, Pumpkin Pie, Delph-Wand and others).
  - Vanilla's other numbers return too, for example IQ Booster at 5,100 Poké instead of 18,000, and vanilla's Tight Belt text.
  - **Six become the remake's own items, with main-series effects:**
    - **Flame Orb** and **Toxic Orb** burn or badly poison their holder.
    - **Amulet Coin:** while a team member holds it, Poké the team picks up is worth double. Remixed's version made defeated foes drop Poké.
    - **Heavy-Duty Boots:** a held item now, not Remixed's exclusive for the Scorbunny line. Traps don't go off when its holder steps on them, as with the Trap Scarf.
    - **TM Moonblast** and **TM Play Rough.**
- **Croagunk's Swap Shop uses vanilla Explorers of Sky's recipes**, read from the exclusive items' own descriptions as before (264 recipes; for example, Cast-Dew and Cast-Card make a Cloud Rock).
- **Move Growth now follows Rescue Team DX instead of Explorers Remixed** (scripts/core/move_growth.gd; no new setup needed). It no longer needs the Remixed ROM, so the option is on the launcher's Game page in every build.
  - Each use of a growing move gives it 1 Exp. (DX gives 1 on every floor of every dungeon).
  - Which moves grow follows DX's own list: damaging moves do and status moves don't, as before, plus DX's exceptions. Vital Throw, Rage, Rock Smash, Pursuit, Bide, Uproar, Knock Off, Doom Desire, Wrap, Future Sight and Revenge now grow. Selfdestruct, Explosion, Seismic Toss, Splash and Struggle don't. Moves DX doesn't have (most Gen 7 moves and everything later) grow if they deal damage.
  - Moves use DX's growth table: 15 Exp. to the first grade-up, then 25, 40, 70 and so on up to 5,000, for 24 grade-ups (Lv. 25). Every grade-up adds 1 power, and accuracy and PP go up on alternating grade-ups. A fully grown move has +24 power, +8 accuracy and +8 PP.
  - As in DX, the move's Exp. starts again from 0 at each grade-up, and stops at the top grade.
  - Ginseng goes back to Red's own boost and no longer gives Move Exp. That was a Remixed rule.
  - DX's growth boosts (its move-growth status, equipment effect, Rare Quality and Dojo tickets) aren't in the remake.
- **The 38 moves Explorers of Sky doesn't have now use the remake's own numbers** (scripts/core/own_moves.gd) instead of Explorers Remixed's. Each takes the power, accuracy, PP and critical-hit rate of the Red Rescue Team move it's most like, so it's as strong as Red's own moves. Before, several hit about twice as hard as Red's: Moonblast went from 35 to 18 (like Psychic), Hurricane from 45 to 20 (like Aeroblast), and Phantom Force from 50 to 14 (like Fly). Type, category and range follow Rescue Team DX, which gives Bulldoze, Dazzling Gleam and Snarl the hit-all-around range and puts Shell Smash back to Normal and Draining Kiss back to Special. The five moves DX doesn't have follow the main games: Pollen Puff, Lunge, Purify, Accelerock and Breaking Swipe.
- **Their animations are in the remake's own code:** each one plays effects from vanilla Explorers of Sky's effect table. They look the same as before.
- **64 more Explorers of Sky moves get Red-scale numbers** (scripts/core/own_moves.gd). They had Explorers Remixed's numbers, which are mostly Explorers of Sky's own, and many were far stronger than anything in Red. Giga Impact had 60 power, Head Smash and Shadow Force 50, Close Combat 43, and Brave Bird and Power Whip 42, while Red's Hyper Beam has 30. Each now takes the power, accuracy, PP and critical-hit rate of the Red move it's most like. Giga Impact is like Hyper Beam (30), Close Combat like Superpower (24), Brave Bird, Flare Blitz, Wood Hammer and Head Smash like Volt Tackle (24), and Stone Edge like Cross Chop (20). The priority moves (Aqua Jet, Ice Shard, Bullet Punch, Shadow Sneak, Vacuum Wave) are like Mach Punch (8). Moves that hit the whole room are like Heat Wave (10), except Roar of Time and Spacial Rend (20). Type, range and side effects stay as in Explorers of Sky.
- **Gyro Ball, Grass Knot and Crush Grip** now work by the main-series rules on Red's scale. Before, all three hit for a flat 10. Gyro Ball is stronger the faster the target is than the user (5 / 10 / 20 / 30). Grass Knot goes by the target's real weight (4 for under 10 kg, up to 24 for over 200 kg). Crush Grip does up to 24, depending on how much HP the target has left.
- **Fling, Natural Gift and Metal Burst** have the remake's own rules. Before, they were flat 10-power hits, and Metal Burst did nothing.
  - **Fling** throws the user's held item without using it up: 12 power for a throwing item, 6 for anything else. It fails with nothing held.
  - **Natural Gift** takes its type and power from the held Berry (main-series values ÷ 5; an Oran Berry makes it a Poison move with 12 power). The Berry isn't used up, and the move fails without one.
  - **Metal Burst**, used right after being hit, strikes the Pokémon that last hit the user for 1.5× the damage taken.
- **Explorers of Sky dungeons use vanilla Explorers of Sky's own lists:** floors, spawns, items and traps now come from the Explorers of Sky ROM instead of Explorers Remixed's. Six dungeons go back to their original length: Ice Aegis Cave 3 floors, Rock Aegis Cave 3, Steel Aegis Cave 4, Aegis Cave Pit 5, Oran Forest 5, and Dark Wasteland 4. Deep Concealed Ruins, Explorers of Sky's unused one-floor placeholder, is no longer listed, and Concealed Ruins now ends at its own last floor instead of leading into it. The spread that adds every other Pokémon still runs on top, so all 980 Pokémon still appear in dungeons. Takes a new setup (Change ROMs).
- **Abilities: no more Explorers Remixed picks.** All 255 Pokémon that had Remixed's abilities now have their own (scripts/core/own_abilities.gd; no new setup needed). Pokémon up to Arceus get exactly what vanilla Explorers of Sky gives them; later ones get their main-series abilities (scripts/core/own_abilities.gd; no new setup needed). Garchomp has Sand Veil, Weavile Pressure, Lucario Steadfast and Inner Focus, and Cherrim Flower Gift.
- **Hidden abilities:** the same Pokémon can also have their main-series hidden ability, for example Sheer Force on Cranidos, Rough Skin on Garchomp and Prankster on Riolu. When a Pokémon has three abilities to choose from, each one you meet or recruit gets two of them at random, so every combination turns up. Its two stay with it in your team and carry over when it evolves.
- **Hidden abilities with the later Mystery Dungeon games' rules:**
  - **Regenerator** (Super Mystery Dungeon): restores 20% of max HP each time the Pokémon climbs the stairs. It used to heal a little every 5 turns.
  - **Justified** (Gates to Infinity and Super Mystery Dungeon): Attack rises each time a Dark-type move hits the Pokémon.
  - **Telepathy** (Super Mystery Dungeon): teammates' moves don't damage the Pokémon.
  - **Pickpocket** (main-series rule, since no Mystery Dungeon game has it): when an attacker next to the Pokémon hits it while it holds nothing, it steals the attacker's held item. Sticky Hold, Alert Specs and sticky items stop it.
- **New abilities, with Explorers of Sky's rules from the pret/pmd-sky decompilation:**
  - **Mold Breaker:** while the Pokémon uses a move, the abilities Explorers of Sky lets it ignore don't work, such as Levitate, Sturdy, Wonder Guard and Static.
  - **Flower Gift:** in sun, the Pokémon and every ally on the floor get +1 Attack for physical moves and +1 Sp. Def against special moves.
  - **Steadfast:** cringing or going cross-eyed speeds the Pokémon up.
  - **Klutz**, with the remake's own rule: a held item's drawbacks stop, its benefits stay. Patsy Band, Whiff Specs, No-Aim Scope, Racket Band, Diet Ribbon, Warp Scarf, Flame Orb, Toxic Orb and Nullify Bandanna do nothing. Heal Ribbon, Munch Belt and Mobile Scarf keep their effect without the extra Belly cost.
- **More abilities from the later Mystery Dungeon games** (Gates to Infinity and Super Mystery Dungeon rules; where those games give no number, Red's 12% or the main series' number):
  - **Victory Star:** the Pokémon and allies next to it hit more often (×1.1 accuracy).
  - **Weak Armor:** a physical hit lowers its Defense and speeds it up.
  - **Healer:** now and then (12%) cures the bad status conditions of teammates next to it.
  - **Poison Touch:** its hits from next to the target sometimes (12%) poison the target.
  - **Mummy:** an attacker next to it that hits it gets Mummy as its ability.
  - **Defeatist:** at half HP or lower, its moves do half damage.
  - **Illusion:** a wild Pokémon with it looks like another Pokémon from the same floor until it's hit (Gates to Infinity; it does nothing on your team).
  - **Iron Barbs** (Super Mystery Dungeon): hurts an attacker next to it, like Rough Skin.
  - **Turboblaze** and **Teravolt** (Gates to Infinity and Super Mystery Dungeon): work like Mold Breaker.
  - **Big Pecks** (Gates to Infinity): its Defense can't be lowered.
  - **Download** (Super Mystery Dungeon and Rescue Team DX): using a move on a foe sometimes (12%) raises its Sp. Atk if that foe's Defense is higher than its Sp. Def, otherwise its Attack.
  - **Analytic** (the remake's own rule; no Mystery Dungeon game has it): its moves do 1.3× damage to the foe that last hit it.
  - **Rattled** (main-series rule): it speeds up when hit by a Bug, Ghost or Dark move, or when it hits a foe with Intimidate with a physical move. In Red, Intimidate weakens physical hits instead of lowering Attack.
  - **Sweet Veil** (Super Mystery Dungeon): it and teammates next to it can't fall asleep, nap, get drowsy or have nightmares.
  - Main-series rules for the Gen 6 abilities that no Mystery Dungeon text covers:
    - **Bulletproof:** ball and bomb moves (Shadow Ball, Sludge Bomb, Energy Ball and others) don't affect it.
    - **Gale Wings:** at full HP its Flying-type moves are used twice for one PP, Mystery Dungeon's stand-in for moving first, as with Prankster.
    - **Friend Guard:** teammates next to it take 25% less damage.
    - **Symbiosis:** when a teammate next to it uses up its held item, it hands over its own.
    - **Aroma Veil:** it and teammates next to it can't be Taunted, Encored, Tormented, Disabled or infatuated.
    - **Stance Change:** Aegislash switches to Blade Forme (Attack and Defense stats swapped) when it uses a damaging move, and back to Shield Forme on a status move.
    - **Grass Pelt** is in place but does nothing yet, because the game has no Grassy Terrain.
  - **Dark Aura** (Super Mystery Dungeon): while it's on the floor, every Pokémon's Dark-type moves do 4/3 damage. **Fairy Aura** now works the same way for Fairy-type moves. It used to boost only the Pokémon with it and its target.
  - **Frisk** (Explorers of Sky): a team member's regular attack on a wild Pokémon shows the item it holds.
  - Main-series rules for the Gen 6 and 7 abilities that no Mystery Dungeon game covers:
    - **Aura Break:** while it's on the floor, the Auras weaken those moves (3/4) instead.
    - **Cheek Pouch:** eating a Berry also restores 1/3 of max HP.
    - **Long Reach:** its moves never touch, so Rough Skin, Static and the like don't trigger.
    - **Battery:** teammates next to it do 1.3× damage with special moves.
    - **Dancer:** when a Pokémon next to it uses a dance move (Swords Dance, Dragon Dance, Quiver Dance and others), it dances too.
    - **Water Bubble:** Fire moves do half damage to it, it can't be burned, and its Water moves do double damage.
    - **Schooling:** Wishiwashi from Lv. 20, above 1/4 HP, has School Form's stats.
    - **Stamina:** each hit it takes raises its Defense.
    - **Fluffy:** damage from attackers next to it is halved, Fire damage doubled.
    - **Steelworker:** its Steel moves do 1.5× damage.
    - **Triage:** its healing moves are used twice for one PP.
    - **Beast Boost:** knocking out a foe raises its highest stat.
    - **Wimp Out** and **Emergency Exit:** a hit that drops it below half HP warps it away, once per floor.
    - **Innards Out:** when knocked out, the attacker takes damage equal to the HP it had left before the final hit.
    - **Full Metal Body:** others can't lower its stats, and Mold Breaker doesn't get past it.
    - **Shadow Shield:** at full HP it takes half damage.
    - **Disguise:** the first damaging hit on each floor only busts the disguise and costs 1/8 of its max HP.
    - **Shields Down:** Minior is in Meteor Form above half HP, which blocks status conditions, and in Core Form below.
    - **RKS System:** in place, but Silvally stays Normal, because the game has no Memories.
    - **Prism Armor:** super-effective hits do 3/4 damage.
    - **Mirror Armor:** stat drops from others land on the one lowering them instead.
    - **Soul-Heart:** each time a Pokémon on the floor faints, its Sp. Atk goes up.
    - **Stakeout:** double damage to a foe that has just arrived on the floor or warped.
    - **Ball Fetch:** holding nothing, it catches a thrown item that lands next to it.
    - **Libero** works like Protean.
    - **Ripen:** Berries it eats restore twice the HP.
    - **Gulp Missile:** after Surf or Dive, the next foe that hits it takes 1/4 of its max HP and gets its Defense lowered.
    - **Propeller Tail** and **Stalwart:** their moves can't be absorbed by another Pokémon's Lightning Rod or Storm Drain.
    - **Punk Rock:** its sound moves do 1.3× damage, and sound moves do half damage to it.
    - **Steely Spirit:** it and allies next to it do 1.5× damage with Steel moves.
    - **Perish Body:** an attacker next to it that hits it gets a 3-turn Perish count, and so does the Pokémon itself.
    - **Wandering Spirit:** an attacker next to it swaps abilities with it.
    - **Ice Scales:** special moves do half damage to it.
    - **Power Spot:** allies next to it do 1.3× damage.
    - **Ice Face:** Eiscue's first physical hit on each floor does nothing, and hail or snow brings the ice back.
    - **Hunger Switch:** Morpeko switches mode every turn, and Aura Wheel is Dark when it's Hangry.
    - **Intrepid Sword** and **Dauntless Shield:** Attack or Defense goes up once on each floor.
    - **Unseen Fist:** its moves from next to the target go through Protect and Detect.
    - **Transistor:** Electric moves do 1.3× damage. **Dragon's Maw:** Dragon moves do 1.5× damage.
    - **Chilling Neigh** and **Grim Neigh:** knocking out a foe raises Attack or Sp. Atk.
    - **Light Metal** and **Heavy Metal:** in place but do nothing, because the game has no weight-based moves.
    - **Well-Baked Body:** Fire moves sharply raise its Defense instead of hurting it.
    - **Wind Rider:** wind moves raise its Attack instead of hurting it.
    - **Purifying Salt:** it gets no status conditions, and Ghost moves do half damage to it.
    - **Seed Sower:** being hit sets Grassy Terrain.
    - **Harvest:** after eating a Berry, it gets the same Berry back as its held item half the time, or always in sun.
    - **Mycelium Might:** its status moves ignore the target's ability.
    - **Gooey:** an attacker next to it that hits it is slowed down.
    - **Toxic Debris:** a physical hit makes it leave a Poison trap on its tile.
    - **Poison Puppeteer:** anything it poisons also gets confused.
    - **Sharpness:** slicing moves do 1.5× damage.
    - **Supersweet Syrup:** once per floor, foes next to it lose evasion.
    - **Zero to Hero:** from its second floor on, Palafin has Hero Form's stats.
    - **Supreme Overlord:** +10% damage for each teammate fainted on this expedition, up to 5.
    - **Vessel of Ruin:** everyone else's special moves do 0.75× damage.
    - **Beads of Ruin:** special moves hit everyone else for 4/3 damage.
    - **Good as Gold:** others' status moves don't affect it.
    - **Quark Drive:** its moves do 1.3× damage in Electric Terrain.
    - **Orichalcum Pulse:** it makes the weather sunny, and its physical moves do 4/3 damage in sun.
    - **Corrosion** and **Tera Shift:** in place but add nothing. In Red, Steel and Poison types can already be poisoned, and the game has no Terastallizing.
  - **Terrains**, a new floor status for the Tapus' Surges: the first time a Tapu is on a floor, its terrain covers the floor for 20 turns and affects grounded Pokémon (not Flying types or Levitate).
    - **Electric Terrain:** Electric moves ×1.3, no sleep.
    - **Psychic Terrain:** Psychic moves ×1.3.
    - **Grassy Terrain:** Grass moves ×1.3 and HP restores every turn. Grass Pelt now works here too.
    - **Misty Terrain:** Dragon moves do half damage, and no new status conditions.
- **Abilities fixed to Explorers of Sky's rules:**
  - **Slow Start** now slows the Pokémon down on every new floor ("is a slow starter!"). It used to halve its Attack for 5 turns.
  - **Snow Cloak** raises evasion in Snow weather too, not only in hail.
  - **Bad Dreams** deals 15 damage each turn to every sleeping foe on the floor. It used to deal 1/8 of their HP, and only to foes in sight.
  - **Aftermath:** a knocked-out Pokémon with it explodes half the time, unless Damp is on the floor or it's raining. Everyone around it takes 40 damage and items lying there are destroyed. It used to always deal 1/4 of the attacker's HP to the attacker only.
  - **Hydration** cures every bad status condition in rain, not just some.
  - **Multitype** can't be swapped away with Skill Swap.
  - **Anticipation:** hitting a foe with a regular attack warns "... appears to be dangerous!" when that foe has a super-effective or one-hit KO move against the Pokémon.
  - **Keen Eye** is back to Red's rule (its accuracy can't be lowered). Explorers Remixed's extra rule, ignoring the target's raised evasion, is gone. This also affects Red's own Keen Eye Pokémon.
  - **Sand Force** also protects from sandstorm damage (Rescue Team DX).
  - **Unburden** works: with no held item the Pokémon is sped up, as in Explorers of Sky.
  - **Unaware** works, with Explorers of Sky's rules: attacking, it ignores the target's Defense changes; defending, it ignores the attacker's Attack changes.
  - **Solar Power** gives +2 Sp. Atk stages in sun (Explorers of Sky) instead of ×1.5 damage, with no HP loss.
  - **Gluttony** works, with Explorers of Sky's rules: the leader's Belly empties faster, food fills it 10% more, and Grimy Food's bad effect is skipped 60% of the time. The **Survivalist** IQ skill gets the same real numbers (it shares this code in Explorers of Sky). It used to give 1.5× food, and its Grimy Food resistance never ran.
- **Sticky held items** no longer work for any of the items above, as in Red.
- **Setup that resumes no longer loses the map scripts:** when a setup stopped at the "extra" step and you pressed Build again, the rebuild of that one step deleted the map scripts the earlier run had already made (data/ground/scripts.json, maps.json, common.json). The setup still said done, and the game then closed when you pressed Play. Each step now only replaces its own files.
- **A broken game data pack sends you back to the setup:** if any of the files the game can't start without is missing, the game opens the setup screen ("The game data in storage couldn't be loaded. Build it again.") instead of crashing.

## v0.8.44 (29 Nov 2026)

- **Setup fixed for new installs ("failed steps: extra"):** the setup downloads the pret/pmd-red decompilation and always took its newest version. On 24 Nov 2026 pret/pmd-red moved the ground object table from an assembly file into C, so a fresh setup stopped at the "extra" step. The setup now downloads the exact pmd-red version the build scripts were written for. A setup that already has the newer download switches back to that version by itself.
- **Partner level-up line:** a partner that isn't one of Red's ten starters said "__partner_conversion_013_04" when it leveled up. The ROM only has partner lines for the ten starters and fills every other species' slot with that placeholder. Red never shows those slots, because its partner is always a starter. Other partners now say their species' own line ("I leveled! Yay!").

## v0.8.43 (22 Nov 2026)

- **New APK needed (updater revision 2):** v0.8.40 added a new script class, which an installed app can't pick up from a patch, so the in-game updater has had nothing newer than v0.8.39 to offer. Install the v0.8.43 APK; later versions come through the updater again. Older APKs skip the new patches instead of loading code they can't run.
- **The launcher's Recruit rate now counts for joining:** the actual roll left the launcher's boost out and used its own copy of the rate. A Pokémon whose info showed "Recruit 100%" could still roll its unboosted rate and not join. The roll now uses the rate the info shows: Friend Bow, the leader's level bonus, the Explorers of Sky items and IQ, the Inviting Orb, and the launcher's boost.

## v0.8.42 (22 Nov 2026)

- **Jirachi grants a wish:** with the Wish Stone, Jirachi now asks "What is your wish?" after the fight and grants it, as Red's JirachiWish_Async does. Before, the game played the dialogue but gave nothing.
  - **Lots of money:** 6 piles of 9 Poké land around Jirachi. The amounts come from Red's Poké table and the floor's money cap.
  - **Lots of items:** 6 piles of 9 of the floor's items.
  - **A Friend Area:** a random Friend Area you don't have yet (not the Legendary Request or Wonder Mail ones). If none are left, Jirachi says so and asks again.
  - **More strength:** 5 piles of 4 from Protein, Calcium, Iron, Zinc, Joy Seed, Ginseng, Life Seed and Sitrus Berry.
  - **Something good!:** finish the dungeon and the surprise waits at the base. As in Red, the game sets EVENT_S08E01 to 2 instead of 1, and Wish Cave's ground script picks it up.
  - Red's grant sequence plays ("Nnnnnnnnnn!", "Taaaaaaaah!", the white flash), then Jirachi spins and falls asleep. Red's warp then opens on its spot above Jirachi, so you can collect everything before you leave. Before, the floor ended right away.
- **Story bosses can join the first time, as in Red:** Red's TryRecruitMonster lets any boss join except a rescue target. Story bosses are kept from joining mid-story by two things: their event flag (set after the recruit roll) and their recruit rate. The remake had only let bosses join in the post-story re-fights, so Lugia (Silver Trench), Kyogre (Stormy Sea), Deoxys (Meteor Cave) and Jirachi's first visit could never join.
  - Lugia joins at Red's 99.9%, which the leader's level bonus brings to 100%.
  - Jirachi needs its Friend Area, Mt. Moonview, first. Red's data marks Lugia, Celebi, the legendary birds, Kyogre and a few others as joining without their area, but not Jirachi. Without Mt. Moonview, Jirachi grants the wish instead.

## v0.8.41 (17 Nov 2026)

- **Attacking out of walls and into walls, as in Red:** CanAttackInDirection goes by the attacker's own terrain. A Pokémon that crosses walls attacks into and out of walls and across their corners; only the dungeon's edge stops it. That means Mobile status, a Mobile Scarf, or one of the wall-walking Ghosts (Gastly, Haunter, Gengar, Misdreavus, Shedinja, Shuppet, Banette, Duskull). Before, no attack could go into a wall tile, so a ghost and a Mobile Scarf holder inside walls couldn't hit each other. Two-tile moves also reach through walls for these Pokémon (sub_806977C), and the partner and wild Pokémon AI use the same rule.
- **Helping Hand only helps allies:** Red's Helping Hand (targeting 0x36, room + TARGETING_FLAG_BOOST_TEAM) boosts only the user's allies in the room. The game data had it as "everyone in the room", so a partner's Helping Hand boosted the enemies too.
- **Every Friend Area resident shows up:** residents past Red's 16 living kinds (14-29) now get extra kinds of their own, and a scene can hold 48 characters instead of Red's 24. Areas holding more than 16 (up to 41, Energetic Forest) show all their residents, who can be talked to and taken into the team like the others. Before, it stopped at 16.

## v0.8.40 (14 Nov 2026)

- **Wonder Mail S for the Explorers of Sky dungeons:** Explorers of Sky's own 34-symbol passwords. Both the Wonder Mail screen and "Make Wonder Mail" now ask whether you want Wonder Mail or Wonder Mail S.
  - The entry screen has 34 slots in two rows of 5 / 7 / 5, like Explorers of Sky's. Its & # = % @ symbols are typed with the ? … ! ♀ ♂ keys, which sit in the same places on Red's screen.
  - The maker makes jobs in the Explorers dungeons you have unlocked (or all of them).
  - The password format is the game's own: the symbol set, the symbol swap and the encryption table come from the Explorers of Sky (US) ROM, with a CRC-32 checksum, and the fields follow pmdsky-debug's mission struct. A real Explorers of Sky password decodes correctly.
  - The setup now makes data/eos_wm.json from your vanilla Explorers of Sky ROM (tools/eos/gen_eos_wm.py). It matches EoS's Pokémon and item numbers to this game's, Unown's 28 forms included. Run the setup again to get it.
  - Job kinds: rescue the client, rescue a target, escort, find an item, deliver an item, and Explorers of Sky's **Guide client**. For a guide job the client comes along like an escort client, and the job is done when you reach its floor ("You've reached a destination floor!").
  - Rewards: money, money + ?, item, item + ?, and Explorers of Sky's special reward: when thanking you, the client asks to join. It joins if you have its Friend Area with room, at the level of the wild Pokémon on the job's floor. EoS can also give an egg for that reward; this game has no eggs.
  - Jobs use this game's difficulty and reward amounts for the floor. Explorers of Sky's other job kinds (explore, prospect, search, take an item from an outlaw, arrest, challenge letters, treasure hunts) are refused, and the game says why.

## v0.8.39 (14 Nov 2026)

- **Swapping places with the shop's Kecleon, as in Red:** walking into the shopkeeper now swaps places with him, as with a teammate (sub_805EC4C). Before, he only said his line and blocked the way. Pressing A still talks to him. The swap doesn't happen while either of you is asleep, confused or held in place, or while he's charging a move, and he stays where he ends up.
- **The Lucario Rank statue:** Red puts it outside your base in the morning scene, once the Lucario Rank letter has come. The remake can also deliver the day's mail when you open the mailbox, without that scene, so the statue never went up. It now does the next time you arrive at your base after that letter has come.

## v0.8.38 (13 Nov 2026)

- **Unown's 28 forms, as in Red:** every Unown was an Unown A, because the game data kept only one Unown. Red keeps A to Z, ! and ? apart, and so does the remake now:
  - Unown Relic spawns the letters Red lists for each floor.
  - Each form has Red's recruit rate (1.8%, or 0.1% for ! and ?).
  - A to N live in Aged Chamber AN; O to Z, ! and ? live in Aged Chamber O?, beside the newer residents moved there.
  - Each form has its own sprite and portrait from PMD Sprite Collab.
  - The Explorers of Sky dungeons' Unown (their lists only say "Unown") come in any form.
  - The Pokédex still counts them as one Pokémon.
  - Run the setup again to get the forms: it downloads just the new Unown sprites and keeps the rest. Until then, the new forms use Unown A's sprite.

## v0.8.37 (13 Nov 2026)

- **Boss entrances, as in Red:** a boss that Red keeps out of sight until its entrance (sub_8086A3C) is now hidden until then, instead of standing in view for the whole scene. Moltres, Zapdos, Articuno, Suicune, Mewtwo, Rayquaza, Ho-Oh and Jirachi then drop in from the sky at the moment their entrance sound plays, each at its own speed from Red's DropInEffect.
- **Mt. Blaze Peak's camera:** the team now walks in from the right while the camera scrolls along with them (sub_8086500 / sub_808654C), so the scene ends with Moltres in the middle of the screen and the team below it. Before, the camera stayed where the scene starts, with the team off to one side and a wall filling the rest. The post-game rematch gets its camera height too.
- **Wall-walking Pokémon:** Gastly, Haunter, Gengar, Misdreavus, Shedinja, Shuppet, Banette and Duskull (Red's MOVEMENT_TYPE_WALL) walk through walls, water and lava, as wild Pokémon and on your team. Before, none of them could.
- **No music on the first floor after a rest stop:** the rest stop's music fade-out kept running into the next floor and stopped its music, so it only started on the second floor. A new song now cancels any fade still running.
- **Pelipper's morning delivery:** your character now stays put until Pelipper has dropped the mail and flown off, instead of being free to walk away between its text boxes.
- **Recruit rate setting and hard-to-recruit Pokémon:** a boosted Recruit rate only helped Pokémon whose chance was already above zero, so Kecleon (-33.9% in Red) stayed at 0% even at the maximum. The boost now also shrinks a Pokémon's starting penalty, and the Pokédex shows the chance with the setting applied. Nothing changes at the default setting.
- **Pokédex "By dungeon":** the Explorers of Sky dungeons you've unlocked are listed too, not only Red's.
- **Your base matches your starter:** the house took its shape from whatever species your hero was at that moment, so changing leader or evolving could turn it into another Pokémon's house overnight. It now follows the species you started as.
- **Aged Chamber O? move, finished:** Pokémon recruited before the split that were still in Aged Chamber AN (whether on your team or not) now move to Aged Chamber O?, on load and whenever you enter an Aged Chamber.
- **Friend Areas with more residents than Red's maps hold:** Pokémon past the number a Friend Area's map places were never shown. They now appear in the area too.
- **The Bonsly statue:** Red's "all training mazes done" check was missing, so the statue at the Dojo never appeared. It now shows up once every training maze is cleared.

## v0.8.36 (12 Nov 2026)

- **Legendaries can join without their Friend Area, as in Red:** Articuno, Zapdos, Moltres, Lugia, Celebi, Absol, Latias, Latios, Kyogre, Groudon, Rayquaza and Deoxys (Red's monster data marks them) can be recruited even though their Friend Areas can't be bought, and their area opens when they join ("... gained access to the Friend Area Legendary Island!"). Before, none of them could ever join. Their other rules are unchanged (the bosses join on a rematch after their story fight).
- **Sky Peak is one trip:** the 5th Station Clearing (the Carnivine fight) was listed as a dungeon of its own. It is now part of the trip, right after the 5th Station Pass, and the whole trip is listed as "Sky Peak" on the dungeon list and the Wonder Map. The Aegis Cave trip gets its EoS name the same way.
- **Prize, Silver, Gold and Prism Tickets have a use:** the Kecleon shop's "Trade Ticket" swaps one for a prize, the better the ticket the better the prize (1★, 2★ and 3★ exclusive items, or a rare item for a Prism Ticket). EoS turns them in at its Recycle Shop, which the remake doesn't have, so these prizes are the remake's. They also no longer turn up in dungeons (the list that keeps them out had the Silver and Gold Tickets under the wrong names).
- **A petrified leader is no longer stuck for good:** when a move petrified the team leader, it got the "until hit" time Red gives other Pokémon instead of Red's 20 to 30 turns for the leader (move_orb_effects_1.c), so the leader shook in place, unable to act, while the enemies kept attacking. A leader already stuck that way is freed on its next turn.

## v0.8.35 (5 Nov 2026)

- **Aged Chamber O? residents move in:** Pokémon recruited before the Aged Chambers were split (v0.8.32) were all filed under Aged Chamber AN, so Elgyem, Espurr, Meowstic and the others stayed there. When your save loads, they now move to Aged Chamber O? (if you own it).
- **Your leader no longer stands in its own Friend Area:** after Make Leader picked a Pokémon from a Friend Area, it still appeared among the residents there while you walked around as it. Team members aren't shown in their Friend Areas any more: they're out with you.

## v0.8.34 (5 Nov 2026)

- **DX recruiting: temporary members stay for the whole trip.** In trips made of two parts (Mt. Thunder and Mt. Thunder Peak, Mt. Blaze and its Peak, Frosty Forest and Frosty Grotto, Mt. Freeze and its Peak, Magma Cavern and its Pit, Sky Tower and its Summit, and the floors before a boss arena), the "had fun on the adventure ... join the team for good?" question and the nickname came at the end of the first part, and the temporary members were gone for the boss. They now come along into the next part and are asked once the whole trip is over, after the boss.
- **Ho-Oh's arrival at Mt. Faraway:** the camera now glides down from the sky to just above your team, and Ho-Oh swoops down from the sky (dungeon_cutscene_hooh.c HoOhDropInEffect). Before, the camera stayed six tiles up for the whole scene, and Ho-Oh was standing there from the start. Latios's first scene at Northern Range gets its camera move too.
- **Partners and traps, as in Red:** a teammate that walks onto a trap the team can see now sets it off, Wonder Tiles included; a hidden trap it walks over, and Trap Seer reveals it instead. A teammate that falls into a pitfall drops out of the dungeon. Partners already walk around the traps they can see.
- **Menus closing during a scene change:** a menu or text box that closed just as the screen behind it changed (for example a dungeon ending into a rest stop) raised a script error. Fixed in every screen.
- **Music build on phones no longer runs out of memory:** some of Red's songs (most of the Friend Area themes) are ambient tracks with loops of 10 minutes or more. Rendering one took about 2.5 GB, and with several songs at once the phone closed the app around the 25th song. They now take less than half that, the same audio comes out, a phone renders at most 3 songs at once (fewer with less free memory), and a setup that was closed part-way keeps the songs it already made.
- **Those long songs no longer go silent:** they played for about 4.5 minutes and were then silent for up to 6 minutes before looping, because the loop was taken from a second play-through that didn't fit in the 15 minutes rendered. They now loop on the whole first play-through.

## v0.8.33 (5 Nov 2026)

- **Buried Relic's Regis, as in Red** (dungeon_cutscene_regis.c): beating Regirock, Regice or Registeel now puts stairs on the floor and drops the part it was guarding where it fell ("Something fell from Regirock's body."). You pick the part up yourself ("... obtained the Rock Part that Regirock was guarding!") and take the stairs. Before, the part never dropped and the game went straight on to the next floor. With all three parts in the Toolbox, they fit together into the **Music Box**. A Regi can join your team on a later visit, once you have its part.
- **Mew needs the Music Box:** Mew only appears in the Buried Relic while the Music Box is in the Toolbox (at most one a floor), and no longer once it has joined. Recruiting Mew ends the expedition at once, as in Red ("befriended Mew!"), keeping everything you found.
- **Meeting Xatu at Great Canyon:** while Xatu is waiting in the Ho-Oh story, the dungeon list sends you on Red's "Meet Xatu" trip through Great Canyon, which ends at the top with Xatu. Before, it was the ordinary Great Canyon trip, which ends back home. The second trip to Mt. Freeze is listed the same way.
- **Rough Skin no longer strikes back after a knockout:** Gible's line (and anything else with Rough Skin) hurt the attacker even when the hit knocked it out, using the whole hit's damage, so a strong attack could faint your own Pokémon. As in Red, a knocked-out Pokémon doesn't counterattack, and neither do Explorers of Sky held items that strike back.

## v0.8.32 (4 Nov 2026)

- **Pokédex inside dungeons:** Others → Pokédex opens the Pokédex during an expedition, with two extra lists at the top: "On this floor" (the Pokémon you have seen on the current floor) and "This dungeon" (everything that lives there). Each entry shows whether you already have that Pokémon on your team.
- **Aged Chamber O? has residents:** both Aged Chambers held the same Pokémon, so O? had none of its own. They are now split: Unown and the Gothita, Solosis, Hatenna and Munna lines live in Aged Chamber AN; Elgyem, Beheeyem, Espurr, Meowstic, Inkay, Malamar, Indeedee, Flittle and Scream Tail live in Aged Chamber O? (families stay together).
- **The camera follows you again in free roam:** since v0.8.31, the view could stay where the last scene left it, so walking to the Friend Areas, the dungeons or town took you out of frame. The camera now goes back to following the leader as soon as you take control.
- **Multi-hit moves stop after a recruit:** a Pokémon that joined your team on one hit of Double Kick, Fury Swipes or Parental Bond kept taking the remaining hits as a new teammate. The remaining hits now skip it.

## v0.8.31 (2 Nov 2026)

- **Cutscenes start where Red points the camera:** many of Red's scenes place an invisible camera marker that the view starts on (ground_effect.c: a camera-type marker with no script runs NORMAL_CAMERA). These were ignored, so in those scenes the view sat in the map's top-left corner, for example on the trees north of your base at the start of the Latias and Latios story, and in Spinda's scene in your base. Fixed everywhere Red uses one (about 150 maps): the ending's ball of light is now in the middle of the sky above the text box, and THE END is centred.
- **Locked vaults and the Key:** some floors (Solar Cave, Wyvern Hill, Buried Relic, Northwind Field, Western Cave, Far-Off Sea, Mt. Faraway) have a vault behind a locked door, as in Red (dungeon_generation.c sub_8051438). The vault used to be placed already open, without its door. It is now solid with the keyhole door until you stand below the door and use a **Key** from the bag: "The closed corridor was opened!", and the room inside, with its item, appears. Anywhere else the Key "can't be used here" and is kept.
- **The ground shakes:** the quake in Magma Cavern ("Qu-quake!"), Groudon's rumbling before the fight and Ho-Oh's arrival shake the floor as in Red (dungeon_cutscene.c), with everyone trembling where Red does it. Earthquake and Magnitude shake the floor while they play (a bigger Magnitude shakes longer).
- **Morning mail:** when new letters arrive in the morning, Pelipper's delivery scene at your base plays ("Flap! Flap!"), as in Red. The Lucario Rank letter's scene follows it.
- **Rank gift and the rare Gonbe day:** the base visitor event that raises your rescue rank now really raises it ("The rescue rank went up from ... to ...!"), and the rare Pokémon Square event after the main story (a 1-in-256 chance each day) can happen.

## v0.8.30 (2 Nov 2026)

- **Text on a black screen shows again:** Red's "message on the background" (the centred lines on a dark screen, like "Thus began ...'s cruel and arduous journey", "I don't want to leave..." and "Your friend is heartbroken..." before the credits) was drawn but never faded in, so none of it could be seen anywhere in the game. It now fades in, waits and fades out as in Red (textbox.c).
- **Moving backgrounds:** the fugitive roads in the snow and the blizzard, the nightmare clouds, the night skies of the ending, the title screen and Pelipper's post office scroll the way Red's maps do (each map's own drift, ground_map.c), so the Pokémon no longer seem to walk on the spot.
- **The starter Pokémon's own animations:** Red's starters number some of their animations differently from everyone else. Being dragged by Gengar played a looping trip-and-fall (so they kept falling over and getting up), and sitting down at the end of the story played a flop onto the back. Now the one being dragged lies limp, and they sit down and hold a pose where Red does.
- **Buried Relic:** the Pokémon News about the Buried Relic now opens it as in Red. Check the mailbox in front of your base once the letter has come; after that Pokémon Square talks about the relic and Shiftry tells you where it is. The letter used to arrive, but the town stayed silent and the relic stayed shut. The Lucario Rank letter's scene at your base plays too.
- **Faster music build (Android and PC):** the music and sound effects step renders several songs at once (one per free core, as memory allows), shows each finished song with the time left ("Music 57/196 (Explorers of Sky) ... about 12 min left"), and reuses Red's instrument bank between songs. The songs come out the same as before.

## v0.8.29 (2 Nov 2026)

- **Monster Houses fill up when you walk in:** as in Red (dungeon_monster_house.c), stepping into a Monster House drops 8 to 12 of the floor's Pokémon from the ceiling around you (on free floor inside the house, within 4 tiles). Only floors made as one big Monster House had Pokémon in theirs; an ordinary house had the message and the music but stayed empty. Partners with the House Avoider IQ skill also stop avoiding the room once it has gone off.

## v0.8.28 (2 Nov 2026)

- **No end-of-dungeon screens where Red has none:** Red shows its end window (The Last Outing) after a cleared dungeon only where the leader can be switched (the later dungeons) or on rescues, and never for the first part of Mt. Thunder, Mt. Blaze, Frosty Forest, Mt. Freeze, Magma Cavern and Sky Tower (dungeon_exit.c, from each dungeon's data). Clearing those, or a story dungeon, now goes straight on into the next scene or part, without The Last Outing and the summary box (Magma Cavern to Magma Cavern Pit, Mt. Thunder to Mt. Thunder Peak, a clear right before a cutscene). Defeats, escapes, rescues and Explorers of Sky dungeons keep them.
- **The falling star (Xatu's warning):** the comet was drawn black and grey: its dark outer layer is meant to be added onto the fiery comet below it (GBA colour blending), but a layer that also has an animated palette was drawn on top instead. It now blends, so the comet burns red, orange and yellow as in Red.

## v0.8.27 (2 Nov 2026)

- **Boss floor cutscenes closer to Red** (from the decompilation's dungeon_cutscene*.c), in every story and legendary boss scene:
  - **The camera** goes where Red's does: it starts on the spot the scene opens on (usually a few tiles above your team, so the boss is in view), glides to what the scene points at and back to your leader before the fight. It used to stay on the leader the whole time.
  - **The team walks in** from below as the scene starts, where Red does that (34 scenes).
  - **The bosses stand in view** during the dialogue, as in Red. They were hidden until the fight began (Groudon, for one, only appeared when the battle started).
  - **Screen effects:** each legendary's own coloured flashes (Groudon red and orange, Rayquaza green, Kyogre blue ...), and Red's fade to white and back where a Pokémon vanishes (Alakazam teleporting away before Groudon).
- **Magma Cavern Pit (before Groudon):** Charizard and Tyranitar lie hurt in view; the camera shows them when your partner spots them and your team walks up to them; at the end your team runs off up the passage before the next floor.
- **Pokédex:** lists every Pokémon in your game (the launcher's Pokémon choice), not only Red's 386, so later generations show up.

## v0.8.26 (2 Nov 2026)

- **Pokémon News letters in the mailbox:** after loading a save, **Store** did nothing (the letter just stayed in the mailbox), and a letter you had already stored could arrive again (A Letter from Pelipper came a second time). The save gives the letter numbers back in a form the lists didn't recognise; they're now read correctly, duplicates are dropped, and every letter can be stored once into the News List, as in Red.

## v0.8.25 (2 Nov 2026)

- **Dungeon walking at Red's pace:** a step took about 0.13 s whatever the Speed option, about 3x faster than *Red Rescue Team* (24 frames a tile at its default Speed: Slow, 12 at Fast; from the decompilation's dungeon_entity_movement.c). The dungeon **Speed** option (Game Options -> Dungeon) now sets the walking pace too: **Slow** is Red's Slow (0.4 s a tile, Red's default), **Normal** is Red's Fast (0.2 s), **Fast** keeps the quicker step (0.13 s). A Pokémon that moves twice in a turn still covers both tiles in one step's time, as in Red. Running (B / Run mode) is unchanged.
- **Vanilla Red preset** also sets Speed to Slow, so a full Red setup walks at Red's speed.

## v0.8.24 (2 Nov 2026)

- **Cutscenes can't hang any more:** if a cutscene stands completely still for about 10 seconds with no text on screen (one Pokémon took its cue a moment too early, so the cue the scene waits for never comes again), the scene's own script carries on. Fixes the hang in Pokémon Square after Mt. Freeze, right after Gengar runs off, where only the music kept playing (reported on the Android build).
- **Story fixes from a full Vanilla Red play-through** (start to credits: 20 dungeons, 419 floors, 1,745 wild Pokémon, every floor and spawn checked against Red's tables, no differences):
  - A rescue destination could open from a posted job alone; as in Red, only an accepted job opens it.
  - A cue an actor wasn't listening for could be handed to it a moment later, so in Pokémon Square (chapter 15) Gengar ran a step ahead of your partner and the scene stopped. A Pokémon that was waiting on another cue, or was released in that same moment, no longer takes it.
- **Kecleon's shop, as in Red:** a calm shopkeeper can't be hit by moves or thrown items. Stealing turns every Kecleon in the dungeon against you (one speed level faster), and only then can a former shopkeeper be recruited after defeating it.
- **Friend Bow (Game page):** Red's one recruitment roll, or the remake's two. Vanilla Red sets it to one roll.
- **Launcher on Android:** the Play / Game / Pokémon / Dungeons / Difficulty pages also open on the APK, and the phone's Back button returns to the previous page.
- **Build tools without git, a C compiler or ffmpeg** (for builds on machines that have none of them): downloads use git's own protocol over HTTPS (tools/http_fetch.py, SpriteCollab in large batches instead of tens of thousands of single files), the decompilation's small data dumpers compile into a shared library with any C compiler including TinyCC (tools/cdump.py), music and sounds encode through libvorbis, LAME and the SoX resampler directly (tools/music/audio_libs.py), and the HD scaling falls back to Scale2x/3x when xBRZ can't be built (tools/scalex.py). A stopped build of the maps, music and sounds step carries on after the parts that finished.
- **Docs:** README, SETUP and CREDITS describe building without git, FFmpeg or a compiler, and credit libvorbis, LAME, the SoX Resampler, TinyCC and Scale2x.

## v0.8.23 (31 Oct 2026)

- **MD-Recomp on the Releases page:** the Windows public build (`MD-Recomp.exe`) is attached to this release. It contains no game data: on its first start it builds the game from your own ROMs (Red Rescue Team alone, or with Explorers of Sky and Explorers Remixed). From this version on it updates itself with the script patches like every other build.
- **Game page (launcher):** each part of the game is either Red Rescue Team's own or the added content, switchable one by one: Pokémon (Red's 386 or all), Dungeons (Red's or + Explorers of Sky), Abilities, Move data, Move animations, IQ skills, Items, Move Growth, Swap Shop, Mega Evolution, Fairy type, Remake rules and Remake items. **Vanilla Red** and **Everything** presets. Saves made with any choice still load.
- **Red Rescue Team's own move animations:** with Move animations on Red's, moves play Red's effects (from the decompilation's effect tables), in Red's order: before the attack, at the hit, the projectile (at Red's speed, arcing where Red arcs) and on each target, with Red's sounds and the user's pose. Full-screen effects (Psychic, Haze, Heat Wave, Powder Snow ...) blend over the dungeon as on the GBA. Moves Red doesn't have borrow a Red move of their type.
- **Every Pokémon can be met:** 54 Pokémon had no spawn anywhere (Yveltal, the Tapus, Arceus, Zacian ...). Now every Pokémon except Kecleon (still recruited only by fighting him as a thief) lives in at least one of Red's dungeons, and in Explorers of Sky's when those are on.
- **Fairer spawns:** a Pokémon added to a dungeon is never much stronger than the floor's own Pokémon at that level (Ultra Beasts and other strong Pokémon could appear at Lv 1 in Purity Forest or Wish Cave), it shares a type with them (about 3,700 placements didn't), and legendaries, mythicals, Ultra Beasts and Paradox Pokémon are rare spawns deep in late-game dungeons of their type.
- **Red's 386 plus your picks:** with Pokémon on Red's 386, the Pokémon page lists every generation (the later ones off) and you can switch on single ones, for example Dialga or the Ultra Beasts; they appear in Red's dungeons.
- **Mega Evolution switch:** on, the Empowerment Seed drops after the story and Mega Evolves (or Primal Reverts) the Pokémon that can; off, neither. The unused Mega Stone item is gone.
- **Fairy type switch:** off, later Fairy Pokémon get their types from before Fairy existed (Togekiss Normal/Flying, Whimsicott Grass, a pure Fairy one Normal) and Fairy moves become Normal, as in Red.
- **Remake rules switch:** on Red's, recruiting, partner AI and status effects follow Red's rules (DX recruiting, Smarter partner AI and burn/poison wearing off are off), and those options leave Game Options. **Remake items:** the Exp. Share on or off.
- **Move Growth and Swap Shop** are switched on the Game page (Move growth left Game Options).
- **ROMs page (launcher):** shows which ROMs the game was built from and rebuilds it from others (add Explorers of Sky and Remixed to a Red-only setup, or go back to Red alone). Your game and saves stay as they are until the new build is done. When a newer version builds the game differently, the launcher says so and offers **Rebuild now** with your remembered ROMs.
- **Red-only setups:** about 100 status moves (Nightmare, Encore, Counter ...) were treated as damaging moves; fixed. They now also get every Mega and Primal form, a working Empowerment Seed and the Exp. Share.

## v0.8.22 (30 Oct 2026)

- **3D view, Friend Areas:** Pokémon stand on soft oval shadows (they were flat grey rectangles), and the figures are sized like in the dungeons (keeping their proportions), so a partner walking right behind the leader isn't hidden behind it.

## v0.8.21 (30 Oct 2026)

- **3D view, Pokémon by walls:** a wall between the camera and a Pokémon turns see-through in a soft window around it, so Pokémon in corridors and beside walls stay in sight while the walls keep their full height.
- **3D view, stairs:** the stairs are an opening in the floor with a stone rim and steps going down, darker toward the back (they were a raised block in v0.8.20).
- **3D view:** the item glint is softer.

## v0.8.20 (30 Oct 2026)

- **Wrong letters fixed (Windows):** once a dungeon's message log had shown text, capitals all over the game could turn into other letters ("Tyait", "Aelly", "Mhunderwave"). The message log's freely scaling copy of the font shared its letter images with the normal font, and the two drew over each other's letters; it's now a separate font.
- **3D view, Pokémon lit again:** with shadows on, Pokémon were shaded by their own shadow and looked almost black (a side effect of drawing them in front of walls in v0.8.19). A hidden copy now casts each Pokémon's shadow.
- **3D view, Pokémon fit their corridors:** figures are a little smaller (more so with the low camera), keeping their proportions, so they stand inside corridors instead of reaching over the wall above.
- **3D view, items on the floor** are small rounded 3D objects made from their icons, with a soft shadow, a gentle bob and a glint now and then. The **stairs** are a short flight of 3D steps. Traps stay flat.
- **Resizing the window:** menus and windows follow the new size and shape. The dungeon menu's team and money window stays at the bottom, windows stay inside the screen, and the move info box, the town / cutscene Yes-No box and the Adventure Log re-place themselves.

## v0.8.19 (30 Oct 2026)

- **3D view only in the Friend Areas:** Pokémon Square (with Makuhita Dojo, Whiscash Pond and the Post Office) and the team base are back to the 2D view; the Friend Areas keep their dioramas.
- **3D figures stand on their shadows:** Pokémon now stand on the middle of their shadow marker at every camera height (they leaned back from below their feet, which lifted them off it). Same in the Friend Areas.
- **3D figures no longer clip:** a Pokémon is drawn in front of the wall behind it and over the floor (as the 2D sprites are), so heads don't vanish into walls and feet don't sink into the ground. Where it stands on screen doesn't change.
- **Move animations in 3D** play on the Pokémon's body at its real height, and at the figures' size instead of squashed with the tilted floor. Status icons, damage and healing numbers, the Awakening glow and the shiny sparkle follow the figures the same way.

## v0.8.18 (30 Oct 2026)

- **3D view in town, the base and Friend Areas:** with Game Options -> 3D View -> View: 3D, Pokémon Square, the team base and the Friend Areas become dioramas too. Each map is raised from its own picture and walk grid: paths and grass lie flat, trees, cliffs and buildings rise with rounded tops, water sits below the ground, and the sky stays in the background where the map shows it. Pokémon are voxel figures with shadows. Walking, talking, menus and cutscenes work as in 2D; maps without a walk grid stay 2D.
- **Second screen (dual-screen devices):** the Attack button is now the autoplay mode switch. It shows Fight or Stairs and flips between them with a tap, also while autoplay is running.
- **Yes / No boxes** no longer hide behind the message box: they're placed after the message box has its final size, and kept on the screen.
- **Wrong letters on Windows:** some menu letters (for example in Game Options -> 3D View) could be drawn from a Windows system font instead of the game's font, giving wrong capitals. The game's font no longer falls back to system fonts.

## v0.8.17 (30 Oct 2026)

- **Launcher restyled:** Red's title artwork fills the background (slowly panning and cross-fading between the three pictures), the Red Rescue Team logo sits beside the menu, the menu and pages use the game's own window frame, and a few starters walk along the bottom. The Windows public build is now called **MD-Recomp** (launcher title and window).

## v0.8.16 (30 Oct 2026)

- **Launcher (Windows public build):** the game opens to Play, Pokémon, Dungeons and Difficulty. Choices are saved for every save file and can be changed at every launch.
  - **Pokémon:** which Pokémon are in the game. Presets (Red only, Gen 1-4, All), a tab per generation with All on / All off, and a switch per Pokémon. Switched-off Pokémon don't spawn, can't be chosen as starter or partner, aren't used in jobs and don't evolve in; story Pokémon and bosses always stay. A floor whose whole list is switched off borrows the nearest floor's Pokémon (or the previous part's, in Explorers of Sky dungeons in several parts).
  - **Dungeons:** which Explorers of Sky dungeons are on the dungeon list, world map, job board and Pokédex. Red's dungeons are always there.
  - **Difficulty:** Easy, Normal and Hard presets, the Hard level curve, and sliders for enemy level, enemy and boss strength, damage taken and dealt, enemies per floor, Exp., recruit rate, money, items, hunger and traps. With the launcher in use, Game Options no longer shows Difficulty and Hunger, and New Game doesn't ask Normal or Hard.
- **Public build setup (Windows):** a build without any game data shows a first-time setup screen. It takes the game folder made by the setup tools (it finds one next to the program), builds the graphics, music and data into the game's own storage (about 410 MB, a minute or two, once), then starts the game. Export preset "Windows Public".
- **3D view:** the stairs, traps, items, the Kecleon Shop floor and the shadow marker under each Pokémon now lie on the 3D floor. They were drawn over the whole view, so they covered Pokémon standing on or in front of them.

## v0.8.15 (29 Oct 2026)

- **Android updates fixed:** the Android build had no internet permission, so it could never reach the Releases page (Auto update and Check for Updates silently failed). The export preset now asks for it; install this APK once and updates work from then on.
- **Main menu:** an update that finishes downloading while the menu is open shows at once in the version line; the restart offer comes with the next pick.

## v0.8.14 (29 Oct 2026)

- **Weather in the 3D view:** rain soaks the floor and walls (darker, shinier, with highlights), splashes on the ground and rings on water; snow settles in drifts on wall tops, floors and grass tips; hail leaves a light coating; fog drifts over the floor in banks; sandstorms blow sand across it; sunny weather brightens and warms the light, cloudy and rainy weather dim and cool it. Wetness and snow build up and fade over a few seconds.
- **Shader packs:** Soft, Cinematic, Claymation and Dream no longer wash out on bright floors; distance fog now thickens toward the top of the screen (the far side of the view) instead of covering everything evenly.
- **Main menu: Check for Updates** asks the Releases page right away (also with Auto update switched off) and offers to restart into a new version.

## v0.8.13 (29 Oct 2026)

- **3D view (new, optional):** Game Options -> 3D View -> View: 3D plays the dungeons as voxel dioramas built from the floor's own tiles. Walls are stone faces in the tileset's cliff colours with rounded tops; the wall material is read from the tile colours (grass and flowers, rock, snow with icicles, puffy clouds, crystal clusters); water and lava sit below the floor, chasms drop deep; the map is extended with wall past its edges, so no black borders. Pokémon are rounded voxel figures made from their sprites, and animate with them. Items, traps, stairs, move animations, status icons, damage numbers and tapping the map work as in 2D. Works in Red and Explorers of Sky dungeons. Quick keys: V next shader pack, Shift+V 2D / 3D (controller: Select+R, Select+L).
- **Shaders for the 3D view:** glowing flowing lava, see-through water with waves, swaying grass and seaweed, torch light around the team on dark floors, Pokémon outlines, 3D rain / hail / snow / sandstorm, and a screen pass for colour and film effects.
- **Shader packs:** Off, Classic, Soft, Vibrant, Cinematic, Retro, Toon, Claymation, Miniature, Storybook, Neon Night, Golden Hour, Monochrome and Dream; 28 settings to adjust any pack (light, colour, outlines, grass, water, lava, torch, glow, fog, corner shading, depth of field, grain, vignette, scanlines, colour fringe, weather, resolution), a Performance preset (Battery / Balanced / Quality), Pack per dungeon (Auto) and Save as my pack. Custom packs (with their own shader code) load from the user folder: see [SHADERPACKS.md](SHADERPACKS.md).
- **Explorers of Sky boss arenas:** the team stands on the arena's marked spots (it was dropped next to the boss), and arenas use their dungeon's graphics instead of Tiny Woods' (the boss rooms' own graphics aren't converted yet). Each boss says a line before the fight.
- **Confusion** now affects the leader too: steps and attacks go in random directions, as in Red.
- **Autoplay modes:** Fight (explore, fight, fetch job items, as before) or Stairs (straight to the stairs; floors with a job are still played in full). In the dungeon Options (Autoplay: Off / Fight / Stairs) and Game Options -> Dungeon.
- **Makuhita Dojo mazes** match the team: wild Pokémon are 1 level above the team's level, on Normal and Hard.

## v0.8.12 (29 Oct 2026)

- **Auto update (script patches):** the game checks this repository's Releases page when it starts and downloads a small patch (the open-source scripts, scenes and shaders, about 600 KB) when there is a newer one. Its size and SHA-256 are checked, and it is used from the next start; at the main menu the game offers to restart into it. Saves are not touched. A patch never holds game data, graphics or music: changes that need those (or a new engine, plugin or project setting) need a new build, and older builds skip the patch. A patch that fails to reach the main menu twice is dropped. Game Options -> Others -> Auto update turns it off; forks set `pmd/update_url` in project.godot. The main menu shows the running version.
- **tools/release/make_patch.py** builds patch.zip and patch.json from the tracked files and refuses a patch that adds a `class_name` the build doesn't know.
- **Intro fixed:** after the Pelipper scene the intro flashed to white and waited for the intro music to end, but the music looped, so the screen stayed white for up to 3 minutes. Red's songs without a loop (the intro, the title screen and the other one-shot tracks) play once again. The black borders stay black during the boot screens' white flash.
- **Choose freely:** the character and partner list is a compact window with 8 rows that scrolls, with the Pokémon beside it, and asks "Is <name> OK?" before going on. The personality test's partner list asks too.

## v0.8.11 (29 Oct 2026)

- **Dungeons in several parts (second screen and Prepare screen):** the hover and the Prepare screen cover the whole trip: every Pokémon of every part, the level range, the floors and the recommended level.
- **Bosses on the dungeon hover,** marked "Boss Lv X" in red (Explorers of Sky's boss arenas and Red's boss rooms).

## v0.8.10 (29 Oct 2026)

- **Explorers of Sky dungeons in several parts are one trip,** as in Explorers of Sky: the dungeon list shows only the first part, clearing a part goes straight on into the next (HP, Belly, items and status carried over), and the last part (usually the boss) ends the trip. The parts follow EoS's own dungeon table (the parts that share a mappa group): Beach Cave, Mt. Bristle, Steam Cave, Amp Plains, Quicksand Cave, Crystal Crossing, Sealed Ruin, Brine Cave, Hidden Land, Temporal Tower, Mystifying Forest, Crevice Cave, Miracle Sea, Aegis Cave, Spacial Rift, Dark Crater, Concealed Ruins, Bottomless Sea, Shimmer Desert, Mt. Avalanche, Giant Volcano, World Abyss, Sky Stairway, Mystery Jungle, Sky Peak, Star Cave, Fortune Ravine, Barren Valley, Dark Ice Mountain, Vast Ice Mountain, Boulder Quarry, Limestone Cavern and Spring Cave. Each part counts as cleared as it is passed; a chain opens when the team is ready for its longest parts.
- **README** lists Move Growth, Hard mode, the Exp. Share, Auto bank, Autoplay and the second screen.
- **README:** the dungeon count counts a dungeon in several parts once (150, 86 from Explorers of Sky).

## v0.8.9 (29 Oct 2026)

- **Status moves fixed (checked against Red's move code):** Light Screen, Focus Energy and Leech Seed set a status nothing read, so they did nothing. Many status moves only said "Nothing happened"; these now work: Counter and Mirror Coat (an adjacent attacker takes the damage back), Endure, Magic Coat, Mirror Move, Mist, Safeguard, Destiny Bond, Rage, Vital Throw, Encore, Taunt (no status moves), Torment (seals a move), Nightmare, Uproar, Wrap, Ingrain, Lock-On / Mind Reader, Pain Split, Haze, Psych Up, Spite, Heal Bell / Aromatherapy / Refresh, Roar / Whirlwind, Teleport, Knock Off, Trick, Foresight / Odor Sleuth, Helping Hand, Perish Song, Spikes, Substitute, Conversion / Conversion 2 / Camouflage, Mimic / Sketch, Role Play, Skill Swap, Metronome and Sleep Talk. As in Red, Disable paralyzes and Assist fails; Flash lowers accuracy, Grasswhistle puts to sleep, Spider Web slows.
- **Protect / Detect** now block attacks (the status was set but never checked). Baneful Bunker, King's Shield, Spiky Shield, Silk Trap, Obstruct, Burning Bulwark and Laser Focus affect the user (they hit the foe in front); Aurora Veil covers the team. Proper messages ("is protecting itself!" instead of "was affected!").
- **Autoplay:** fetches the item of a find-item job on its floor; explores the floor and fights what it sees, then patrols the rooms for foes until about 400 turns have passed before going down (walking over the stairs no longer takes it down early; the wind still sends it to the stairs); linked moves fire as their whole chain, scored by the chain's power.
- **Linked moves in the Moves menu:** Red's double line over each move that starts a chain, so linked moves read as one group.
- **Healing shows the HP gained in green** over the Pokémon (moves, items, drain, abilities), like Red.

## v0.8.8 (29 Oct 2026)

- **Counter / Mirror Coat and several beam effects** no longer hang for 4 seconds: a flag in one frame's duration was read as 257 frames.
- **Recruiting:** the pause between the join fanfare and the nickname question is about 0.7 s (Red's 2.7 s).
- **Paralysis, Petrified and Shadow Hold** make the Pokémon shake, like Red (x += frame counter & 2).
- **Level ranges ignore boss arenas:** an Explorers of Sky arena floor (and Red's floor-wide boss rooms) never spawns its list, so it no longer counts in the level range, the Pokédex locations, the second-screen spawn list or Hard mode's spread (Labyrinth Cave: Lv 9-12 on Hard, was 9-70).

## v0.8.7 (28 Oct 2026)

- **Exp. Share** (new held item): the Pokémon holding it gains 50% more Exp. from KOs in dungeons. Town Kecleon stocks one on about 1 day in 50 (4000 Poké).
- **Explorers of Sky money:** EoS floors store the Poké cap divided by 5 (FloorProperties max_money_amount_div_5); they used Red's x40 and paid about 8 times too much.
- **Bulletin Board / Job List:** with a second screen the list is a small window in the corner (title, status, rank) so the map stays in view; the job details are on the second screen, which now uses the whole panel above the buttons.
- **Hard mode:** Makuhita Dojo's mazes follow the story level curve (they were treated as post-game, Lv 70+).

## v0.8.6 (28 Oct 2026)

- **Auto bank** (Game Options -> Others, on by default): the money carried goes into the Felicity Bank when a dungeon ends; in town, shops and services (Kecleon, Wigglytuff, Xatu, Croagunk, Gulpin, story NPCs) take the money on hand first, then the bank. Dungeons still need the money carried.
- **Kecleon wares** are no longer picked up by walking onto them: their name and price show in the log; the Ground menu picks one up (unpaid, as before).
- **Item descriptions on the second screen scroll** (drag, right stick, mouse wheel) when they don't fit.

## v0.8.5 (28 Oct 2026)

- **Second screen in town (story mode):** team, rank, location, play time, money, day and job count, with Menu / Job List buttons (only while walking freely).
- **Friend Area hover:** in the Friend Areas lists the second screen shows the Pokémon living there (portrait, name, level).
- **Back to the base's south exit** when the trip or the Prepare screen for an Explorers of Sky dungeon is cancelled (it went to the Friend Areas side).

## v0.8.4 (28 Oct 2026)

- **Menus remember the cursor** (each menu returns to the row used last; Yes/No prompts always start fresh).
- **Long lists scroll** with the cursor.
- **Recruiting:** "Summary" in the join prompts at the end of a dungeon.
- **Abilities:** a Pokémon listed more than once in Remixed's data takes the entry named after it; fixes Greninja / Frogadier (Torrent + Protean), Dialga / Palkia (Pressure + Anticipation), Rotom, Sneasler.

## v0.8.3 (28 Oct 2026)

- **Dungeon info on the second screen:** highlighting a dungeon in a dungeon list shows its wild Pokémon as portraits with names in the Pokédex colours (white = no Friend Area yet, green = Friend Area owned, cyan = recruited; unseen ones are silhouettes named ???), the level range and "No recruiting here" where it applies. Long lists scroll (drag on the second screen, right stick, or the mouse wheel in the PC window).
- **Hold A+B to keep waiting** (Red): after a short pause, turns keep passing while A+B, the Wait key or the on-screen Wait button is held.
- **Reviver Seed:** reviving shows Red's beam of light with its sound (sub_8042148), and a used Reviver Seed turns into a Plain Seed as in Red.
- **Inviting Orb / Rare Quality Orb** now work: defeated Pokémon are twice as likely to join for the rest of the floor.

## v0.8.1 (28 Oct 2026)

- **Recruiting in Explorers of Sky dungeons:** the story, Special Episode and post-game EoS dungeons now allow recruiting (EoS turned it off for story reasons that don't apply here). A boss floor (Pits, Peaks, Chambers, Summits ...) has no recruiting the first time; once its dungeon is cleared, recruiting works there and the boss itself can join (and be shiny-hunted). Lv 1 dungeons (Zero Isle East / West / South, Destiny Tower, Deep Concealed Ruins) still don't allow it; Red's own dungeons keep Red's rules.
- **Prepare screen on Hard:** "Rec. Lv" and "foes X-Y" follow the planned level curve, with a Hard tag.
- **Pokédex "Where it appears":** open Explorers of Sky dungeons are named instead of "???"; dungeons without recruiting are tagged; on Hard the levels follow the planned curve.

## v0.8.0 (28 Oct 2026): Move Growth, Hard mode level curve

- **Move Growth** from Explorers Remixed (SkyTemple's patch, the Gates to Infinity system), option Game Options -> Dungeon -> Move growth (on by default). Damaging moves level 1-25 with Remixed's table (tools/eos/gen_move_growth.py reads BALANCE/mgrowth.bin): up to +30 power, +30 PP and +12 accuracy. Each use gives the move 3 Exp.; a move's level is shared by every team member that knows it; enemies never benefit.
  - Ginseng gives 300 Move Exp. (1000 when lucky) to the leader's topmost growing move while the option is on; Red's Ginseng otherwise.
  - Moves list shows "Lv.X"; the move info page shows the power / accuracy bonus, Exp. to the next level and the PP bonus.
- **Red's Ginseng boost now counts in damage** (it was stored on the move but never added to its power).
- **Hard mode:** wild Pokémon keep arriving up to 20 per floor (was 10), one every 24 turns (was 36). Floors with a Monster House keep Red's cap.
- **Hard mode follows a planned level curve** instead of following the team: every story dungeon has its own wild range (first to last floor) and boss level, ending with Rayquaza at Lv 70 (Mt. Steel 8-11 / Skarmory 14, Sinister Woods 12-18 / Team Meanies 20, Mt. Thunder Peak / Zapdos 32, Mt. Blaze Peak / Moltres 46, Frosty Grotto / Articuno 50, Magma Cavern Pit / Groudon 65 ...). Red's spread between the species of a floor is kept.
  - Side dungeons and EoS dungeons that open during the story: Red's level mapped onto the curve.
  - Post-game dungeons: Lv 70 on the first floor, +1 every 3 floors, up to 100; bosses there at least Lv 75.
  - Backstop: a team 10+ levels above a floor raises its Pokémon by half of the difference past 10.
  - Lv 1 dungeons and Kecleon are unchanged; fixed boss HP grows with the boss's level.

## v0.7.0 (28 Oct 2026): Hard mode

- **Difficulty: Normal / Hard**, chosen when a new adventure starts and changeable any time in Game Options -> Dungeon -> Difficulty. Hard only changes levels; AI, items, hunger, rescues and recruiting stay Red's.
  - Wild Pokémon: when the team's average level is above the floor's usual level, every wild Pokémon rises by the difference (Red's spread between species is kept), plus 3 levels.
  - Bosses (story and EoS): the higher of their own level and the team's average, plus 3. Fixed boss HP (Rayquaza's 600, the EoS arenas) grows with the level. No extra moves.
  - Kecleon and other Lv 90 Pokémon, and Lv 1 dungeons, are not scaled.

## v0.6.44 (28 Oct 2026)

- **Silent Chasm entrance:** the mist layer is blended onto the cliff as on the GBA (BLDALPHA 16/16) instead of covering it in black, and drifts right 1 px every 4 frames (GroundMap action for MAP_SILENT_CHASM_ENTRY). The same blending fixes the Personality Test and Nightmare backdrops.

## v0.6.43 (28 Oct 2026)

- **No more cloned team members:** a team member that also lives in a Friend Area was written to the save twice and became two Pokémon after loading, so the Prepare screen could add it again. Every Pokémon now has an id; loading merges the copies and removes clones made by older builds (shinies and look-alikes with other moves are kept).
- **Kecleon Shop wares are picked up by walking onto them** (still unpaid, price shown in the Toolbox), with Red's messages, instead of "That's for sale."

## v0.6.42 (28 Oct 2026)

- **Job clients leave in Red's beam of light** (effect 318 with sound 850, dungeon_jobs.c sub_8042A34) after a rescue, delivery or escort; the game waits for it before asking to leave.
- **Mega Evolution** (Empowerment Seed) uses a DX-style glow: the Pokémon turns white in a burst of light and sparkles, changes form, and the glow fades.

## v0.6.41 (28 Oct 2026)

- Leaving a dungeon from the "mission completed, leave now?" prompt counts as leaving (Red's STARTMODE 10): no boss arena or "dungeon cleared" scripts.

## v0.6.34 - v0.6.40 (27-28 Oct 2026)

- **Partner AI:** partners no longer refuse swaps, ping-pong in corridors or take detours; better following with 3+ members.
- **Throwables** are given to a partner as a whole stack; exclusive items show their star rating; the item under the cursor is described on the second screen.
- **Croagunk's Swap Shop** (from Explorers Remixed): in front of the base next to Kecleon, Remixed's recipes, daily stock (tools/data/gen_swap_shop.py).
- **EoS jobs** get the job envelope marker in the dungeon list; **cleared marks** option (stars in dungeon lists, gold world-map markers, DX).
- **Boss floors:** Sinister Woods / Mt. Steel and other dungeons with a boss after the last normal floor go on to the boss instead of ending.
- **Options:** Auto save on/off, right-stick zoom in dungeons and on story maps, Debug NPC (Porygon at the base: flags, jump to a chapter, side stories).
- **Story fixes:** forming the team no longer jumps the story to the post-game (wrong base upgrade, Zero Isle / Destiny Tower showing up early); EoS unlocks use team levels only and post-game dungeons wait for the post-game; Friend Areas open again from the map; the base matches the hero's species.

## v0.6.33 (27 Oct 2026)

- **Leader statuses:** as in Red (sub_80701A4), the leader's turn passes by itself while asleep, frozen, wrapped, petrified, unable to move, infatuated or biding, with Red's message ("... is asleep!"). Before, you could still act.
- **Kecleon Shop floor** drawn with Red's shop carpet tile; attacks and moves ignore the shopkeeper (Red's TREATMENT_IGNORE) and A while facing Kecleon talks to it. After a theft Kecleon can be fought.
- **Partners:** a sleeping foe next to a partner is no longer picked as its target (it used to stand there without attacking); a partner idle away from the leader for 3 turns drops its target and follows, and after 6 Red's AI takes over for a turn.

## v0.6.32 (27 Oct 2026): Kecleon Shops

**Kecleon Shops in dungeons** (Red's dungeon_kecleon_shop.c, with Red's own lines)
- The shop rooms the floor generator makes now have their Kecleon (Lv. 90) standing in the middle. Wares are half from Red's Kecleon lists and half Explorers of Sky items (stronger ones on deeper floors).
- Pick wares up (they stay unpaid, shown in green with their price in the Toolbox); leave your own items on the shop floor to sell them.
- Stepping in: "Ah, welcome~♪" and the shop theme. Stepping out while owing: Kecleon comes over, offers for what you left, then asks you to pay. Talking to Kecleon does the same.
- Saying no, not having the money, or leaving while no Kecleon can stop you makes you a thief: "Help! Thief! I've been robbed!", the Stop Thief! theme, Kecleon turn hostile and more Kecleon (Lv. 90) arrive every 5 turns.

**Also**
- Wonder Tiles are always visible and stay after use, reset multiplier effects too, aren't stopped by a Trap Scarf, and use Red's lines ("...'s stats returned to normal." / "...appear unchanged.").
- Partners no longer give up on routes longer than 8 steps, and walk around a teammate who is fighting in the way instead of waiting behind it.

## v0.6.31 (27 Oct 2026)

- **Partners don't freeze at room entrances:** when the way to the leader is blocked by a known trap or an untriggered Monster House room, partners go through it; with no way at all they use Red's following for that turn instead of standing still.
- **Kangaskhan Storage order:** Explorers of Sky items now sort in proper order with Red's (as the Toolbox Sort).
- **Sort while selling or storing:** in Kecleon's sell list and Kangaskhan's store list, Select (or the Sort button) sorts the bag; L / R still mark several items.

## v0.6.30 (27 Oct 2026)

- **Saving on a boss floor:** a Quicksave or autosave made on a boss / fixed floor now saves the team as it arrived there. Loading it builds the floor again and plays the boss scene again, instead of resuming in the middle of it.
- **Red's moving animations:** take-offs, landings, jumps and fly-ins in story scenes now move the sprite as in Red (offsets and timing read from the decompilation; new build step `anim_offsets`). Skarmory now flies off the screen after the Mt. Steel fight instead of vanishing mid-scene.
- **Fainting:** Pokémon without a faint animation hold their hurt pose and, if they float (Skarmory, Zubat ...), come down to their shadow before fading; those with one play it to the end.
- **Explorers of Sky jobs:** cleared Explorers of Sky dungeons now get jobs on the board, with difficulty from each floor's Pokémon levels, no jobs on boss arena floors and rewards from the dungeon's own items.
- **Message size** (Game Options): Small / Normal / Large for the dungeon message box and the message log.
- **Portraits on wide screens:** story portraits keep their side of the screen (right-side ones keep their distance from the right edge, centre ones stay centred) instead of drifting toward the middle.
- **Item sprites** in Kecleon's shop, Kangaskhan Storage, the treasure-box list, the reward screen and the job board's reward line.

## v0.6.29 (27 Oct 2026)

- Recruiting doesn't start until Wigglytuff gives the team its first Friend Areas (Wild Plains and Mist-Rise Forest).
- DX recruiting also needs the Pokémon's own Friend Area, as in Red; the rest stays DX (2-tile range, temporary members up to 8, the choice when you leave).

## v0.6.28 (27 Oct 2026): DX recruiting, smarter partners

**Recruiting**
- New Game Options setting **Recruiting: DX / Red** (DX by default), from *Rescue Team DX*:
  - The leader can recruit with the final hit from up to 2 tiles away; the recruit rate is Red's.
  - A defeated Pokémon joins for this dungeon only, up to 8 team members, and doesn't need its Friend Area yet. Like in DX, temporary members use no PP, gain no Exp., hold no items and don't take tactics.
  - Leaving the dungeon, each temporary member whose Friend Area you have asks to join for good (nickname then). The others, and any you turn down, go home and leave some Poké, more the longer they stayed. If the team faints they're all lost.
- Recruiting follows Red's story gates: Skarmory, Gengar's gang, the legendary birds, the Regis, Mankey and others can only join after their story event. Latios and Latias never join from a dungeon; they join through the story, and Latios now brings his Friend Area. Mew doesn't join while you're on a friend rescue.
- Red's base visitor event: a Pokémon sometimes visits the team base and asks to join.

**Smarter "Let's go together!"**
- New Game Options setting **Partner AI: Smarter / Red** (Smarter by default). It only changes partners on "Let's go together!"; other tactics and wild Pokémon keep Red's AI.
- Partners attack foes within 3 tiles of you or them, staying within 4 tiles of you. They protect the leader first, then help with the foe you're fighting, then go for the weakest, and leave sleeping foes alone.
- Moves are picked by estimated damage: no moves the foe is immune to, no status move on a foe that already has it, the normal attack to finish weak foes (saves PP). Line and 2-tile moves are lined up from range.
- Real pathfinding around walls and teammates, following the leader out of sight, swapping places in corridors, walking around known traps. A partner below 1/4 HP stays back, and a foe the leader could recruit is left for the leader's last hit.

**Controls and screens**
- Controller: **L + A / B / X / Y** use moves 1-4 (a linked move fires its chain). Holding **L** shows which button uses which move, with PP. The message log moved to **L + Select**.
- A tap of **R** turns toward the nearest enemy without switching on the grid (Start still does).
- The HP bar's length follows the leader's max HP, like Red's, reaching the full width at 200 max HP.
- The set-move, partner-move and set / sticky item marks are the game's own icons from the ROM font.
- Items show their sprite in the dungeon bag, the Toolbox and the give-item list.

## v0.6.27 (27 Oct 2026): playable without a controller

Every screen and menu was checked for actions that needed a controller.
- **Tap outside a menu to close it** (Red's B), for the menus that didn't have this yet: Bulletin Board, Pokédex filters, shop and bank choices and many story choices. The finger that opened a menu doesn't close it on release; menus that can't be cancelled in Red still can't.
- **Wonder Mail maker:** Back button on the Pokémon / dungeon / item lists and a Done button on the finished-code page.
- **Number picker** (bank amounts and similar): a tap outside cancels.
- **Moves screen:** ▲ / ▼ buttons in the title bar move the selected move up or down (was Shift + Up/Down only).
- **Run by touch:** push the joystick past its ring (it turns gold) to run: Red's run in dungeons, faster walking in town and on story maps.
- **Turn in place by touch:** in dungeons, tap your own Pokémon to face the nearest enemy (again to cycle, or one step around with none near). On an item, stairs or a known trap the tap opens that tile's menu as before.
- **Windows:** new export option "Windows (exe + pck)": a small `PMDRed.exe` plus the game data in `PMDRed.pck` next to it (the single-file .exe is still there).

## v0.6.26 (27 Oct 2026): touch controls

- **Mark several items by touch:** in Kecleon's sell list and Kangaskhan's store / take lists, hold an item to mark it (Red's highlight bar). While anything is marked, a tap marks or unmarks more; **Done (N)** sells or stores them all and **Mark all** marks every item. Kangaskhan's "Mark" command now stays in marking mode.
- **Bag scrolling and sorting:** lists can be swiped (up/down scrolls, left/right turns the page), with scroll arrows in the title bar when items are hidden. A Toolbox page holds 10 items but shows 8, and the last two used to be reachable only with arrow keys. New **Sort** button (Red's item order) in dungeons and town.
- Menus act when the finger lifts, so a swipe never opens an item by accident.
- **Joystick on story maps:** Pokémon Square, the team base and the other story maps show the on-screen pad, A and Menu buttons, like dungeons. Hidden on the boot, title and quiz screens.
- **Back buttons:** the job board and the Pokédex list can be closed by touch. The Friend Area map works by touch: tap an area to walk toward it, tap the one you're on to choose it, Back to leave.

## v0.6.25 (27 Oct 2026)

- **Team base:** fixed the base showing another style's house or the wrong version of the room. Red keeps 6 maps per base style (3 outside, 3 inside); the engine counted 3.
- **Pokédex colours like Red:** white = you don't have its Friend Area yet, green = you have the Friend Area, cyan = recruited.
- Red's music loops from its loop point (tracks built by the new music renderer).
- Repository: one-command build (`build_all.py`) that makes all assets and data from your own ROMs and public resources; CREDITS.md and CREDITS_SPRITES.md.

## v0.6.24 (26 Oct 2026)

- **No more random pauses between steps:** Pokémon that only wait (asleep, idle, far away) no longer make the leader stop after each step, and fights off screen resolve without animation waits. Fights on screen still play out as in Red.

## v0.6.23 (26 Oct 2026)

- **Partners put what they pick up in the Toolbox** (Poké goes to your money); they only hold an item when the Toolbox is full, as in Red.

## v0.6.22 (26 Oct 2026)

- **Boss fights fixed:** bosses in fixed rooms can move and attack again (the unbreakable floor of boss rooms was treated as a wall), boss music plays, Team Meanies walk in and stand where they do in Red, and story bosses never start asleep. All Red story bosses and the 40 Explorers of Sky boss arenas checked.
- **Smoother on the AYN Thor:** the second screen is only redrawn when something on it changes, instead of being copied from the GPU 30 times a second.
- Wild Pokémon no longer stand on Poké forever trying to pick it up.

## v0.6.21 (26 Oct 2026): shiny hunting

- Bosses and story legendaries can be shiny: 1 in 50, 1 in 20 after the story.
- After the story a legendary keeps coming back until you have its shiny; only the shiny can join a second time.
- Newer legendaries met as wild Pokémon can be shiny.

## v0.6.20 (26 Oct 2026): items, abilities, Megas, shinies

**Items**
- Every Red item, orb, seed and food does what it does in Red (values from the decompilation).
- Held items such as Persim Band, Pecha Scarf, Insomniscope, Twist Band, Joy Ribbon, Sneak Scarf, Racket Band, Warp Scarf, Trap Scarf, X-Ray / Goggle Specs and the Pierce / Long Toss items.
- Orb moves (Escape, Trawl, Cleanse, One-Room, Fill-In, Pounce, Itemize, Hurl, the weather orbs and more).
- 1,051 *Explorers of Sky* / *Explorers Remixed* items: held items, seeds, orbs, TMs (taught from the base menu) and 909 exclusive items that boost the Pokémon or type they belong to.
- Exclusive items drop by floor level, rarer the more stars; recruit treasures (Golden Mask, Amber Tear, the seven instruments) help recruiting when the leader holds them.
- Gold Thorn, Rare Fossil and Golden Apple as rare deep-floor drops.
- Level-reset dungeons send your items to Storage with a message.

**Abilities**
- All of Red's abilities work, inside and outside the damage formula.
- *Explorers of Sky* abilities and *Explorers Remixed*'s custom abilities; 377 Pokémon outside Red got their Remixed abilities.
- Mega abilities: Tough Claws, Parental Bond, Strong Jaw, Mega Launcher, Sand Force, Fairy Aura, Berserk, Regenerator, Lightning Rod, Primordial Sea, Desolate Land, Delta Stream.

**Dungeons**
- *Explorers of Sky* dungeons use *Explorers Remixed*'s spawn and item lists (157 dungeons, including Deep Concealed Ruins).
- Pokémon that appeared nowhere were spread into dungeons that fit them (354 placements).

**Treasure boxes**
- 12 box types drop on floors of level 15 and up; the green Kecleon opens them for 150 Poké (usually an exclusive item for your team, sometimes a rare item).

**Mega Evolution (Empowerment Seed, from *Rescue Team DX*)**
- Awakened until the next floor: stats ×1.5, linked moves always crit, no type disadvantages.
- Mega-capable Pokémon take their Mega form, Kyogre and Groudon their Primal form; they change back on the next floor.
- 21 Megas added (Venusaur, Blastoise, Gyarados, Mewtwo X, Salamence, Metagross, the Primals and more), each with its real ability.
- Seeds drop after the story and in treasure boxes; partners get a prompt next to strong foes.

**Shinies**
- 1 in 200 wild Pokémon is shiny (961 Pokémon have SpriteCollab shiny colours), with a sparkle when it comes into view.
- Recruited shinies stay shiny in dungeons, towns and Friend Areas, with shiny portraits; shiny Megas use the shiny Mega colours.

**Status**
- Status durations follow Red's tables everywhere (traps, items, orbs, abilities).
- Water heals a burn; lava thaws and burns Pokémon that don't live in lava; the leader loses Belly moving inside walls.
- New option "Burn/poison wear off" (on by default): burn, poison and bad poison end after 5–7 turns.

**Shops**
- Multi-select in Kecleon's shop and Storage uses Red's highlight bar; the TM & Orb Kecleon is purple, as in Red.

## v0.6.19 (26 Oct 2026)

- Autoplay and partners throw throwable items (Item Master, held throwables).
- Partner item prompts: low HP offers an Oran / Sitrus Berry, a status offers the matching cure, fainting offers a Reviver Seed.
- Reviver Seed and Heal Seed effects fixed.

## v0.6.18 (26 Oct 2026)

- Tapping through text no longer skips script events or freezes cutscenes (the Pelipper mail scene).
- Double taps in the same frame are ignored in dialogue; the cutscene safety net only steps in when every script is really stuck.

## v0.6.17 (26 Oct 2026)

- Game Options work by touch: tap the left or right half of a value to change it.

## v0.6.16 (26 Oct 2026)

- The naming screen works by touch: letters, OK and Back.

## v0.6.10 – v0.6.15 (25–26 Oct 2026)

- Fixes to the ground script runner, the floor generator, rescue jobs, story progress and move data.

## v0.6.1 – v0.6.9 (25 Oct 2026)

- Menu-size slider, quicksave and town fixes (v0.6.1); story, ground, dialogue and theme fixes (v0.6.2); dungeon terrain rendering (v0.6.3); a story autopilot for testing and autoplay (v0.6.4); Friend Area and fixed-room data corrected (v0.6.7, v0.6.9).

## v0.6 (25 Oct 2026): Red's presentation

- Boot sequence and title screen, main menu, naming screen, Adventure Log, save messages, Trade Items, Wonder Mail entry.
- Dungeon presentation: status icons, results screen, floor banner, Red's dungeon map, weather and darkness, water and lava animation, boss arena tilesets.
- Ornaments, Luminous Cave and evolution, Makuhita Dojo, ending credits.
- Red's base menu, Game Options, shops and their text, Pokémon News, Post Office, Friend Rescue, dungeon list.
- Red's world map and Friend Area map, plus an *Explorers of Sky* world map.

## v0.5 – v0.5.2 (25 Oct 2026)

- Ground maps, music, every Pokémon's sprite sheets and portraits, move effects, tilesets and credits brought in; new audio, HUD and move-effect code.
- Dungeon view modes (grid / highlight) and Red's trap graphics.

## v0.4 (25 Oct 2026)

- Red's story ground scripts run in the engine.
- *Explorers of Sky* music (196 tracks) and move animations; every SpriteCollab animation for every Pokémon.

## v0.3 (24 Oct 2026)

- Red's 140 fixed rooms and the story boss fights with their original dialogue (Skarmory, Team Meanies, Zapdos, Moltres, Articuno, Groudon, Rayquaza and the post-game legendaries).
- Separate build for the AYN Thor.

## v0.2.1 (24 Oct 2026): first Android build

- Red's ground map backgrounds.
- Earlier internal builds ported the core from the pret/pmd-red decompilation: floor generator, combat, dungeon AI and turn rules, personality quiz, rescue jobs (Pelipper board, Job List), Wonder Mail (byte-compatible codes and a code maker), Red's dungeon menus, IQ skills, tactics and Gulpin's Link Shop; plus *Explorers of Sky* IQ skills, quality-of-life options and AYN Thor dual-screen support.
