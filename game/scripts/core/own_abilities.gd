extends RefCounted
## The abilities the remake gives Pokémon that Red Rescue Team doesn't have. Pokémon that are in Explorers of Sky get exactly the
## abilities vanilla Explorers of Sky gives them (its monster.md); later Pokémon get their main-series
## abilities. HIDDEN adds each one's main-series hidden ability to its pool: a Pokémon rolls two abilities from the
## pool when it's made (DB.roll_abilities), so every combination turns up. Loaded by path (DB), so changes here
## ship in a patch.

const ABILITIES := {
	# Explorers of Sky (vanilla monster.md)
	"0408": ["mold-breaker"],                   # Cranidos
	"0409": ["mold-breaker"],                   # Rampardos
	"0410": ["sturdy"],                         # Shieldon
	"0411": ["sturdy"],                         # Bastiodon
	"0416": ["pressure"],                       # Vespiquen
	"0420": ["chlorophyll"],                    # Cherubi
	"0421": ["flower-gift"],                    # Cherrim
	"0427": ["run-away", "klutz"],              # Buneary
	"0429": ["levitate"],                       # Mismagius
	"0433": ["levitate"],                       # Chingling
	"0445": ["sand-veil"],                      # Garchomp
	"0446": ["pickup", "thick-fat"],           # Munchlax (PokeAPI; Red's leftover slot had Pressure)
	"0447": ["steadfast", "inner-focus"],       # Riolu
	"0448": ["steadfast", "inner-focus"],       # Lucario
	"0461": ["pressure"],                       # Weavile
	"0465": ["chlorophyll", "leaf-guard"],      # Tangrowth
	"0468": ["hustle", "serene-grace"],         # Togekiss
	"0475": ["steadfast"],                      # Gallade
	"0478": ["snow-cloak"],                     # Froslass
	"0479": ["levitate"],                       # Rotom
	"0480": ["levitate"],                       # Uxie
	"0481": ["levitate"],                       # Mesprit
	"0482": ["levitate"],                       # Azelf
	"0483": ["pressure"],                       # Dialga
	"0484": ["pressure"],                       # Palkia
	"0486": ["slow-start"],                     # Regigigas
	# batch 2 (Explorers of Sky up to Arceus, then the main series)
	"0487": ["pressure"],                # Giratina
	"0488": ["levitate"],                # Cresselia
	"0489": ["hydration"],               # Phione
	"0490": ["hydration"],               # Manaphy
	"0491": ["bad-dreams"],              # Darkrai
	"0492": ["natural-cure"],            # Shaymin
	"0493": ["multitype"],               # Arceus
	"0494": ["victory-star"],            # Victini
	"0498": ["blaze"],                   # Tepig
	"0499": ["blaze"],                   # Pignite
	"0500": ["blaze"],                   # Emboar
	"0524": ["sturdy", "weak-armor"],    # Roggenrola
	"0525": ["sturdy", "weak-armor"],    # Boldore
	"0530": ["sand-rush", "sand-force"], # Excadrill
	"0531": ["healer", "regenerator"],   # Audino
	"0537": ["swift-swim", "poison-touch"], # Seismitoad
	"0541": ["leaf-guard", "chlorophyll"], # Swadloon
	"0547": ["prankster", "infiltrator"], # Whimsicott
	"0562": ["mummy"],                   # Yamask
	"0563": ["mummy"],                   # Cofagrigus
	"0566": ["defeatist"],               # Archen
	"0567": ["defeatist"],               # Archeops
	"0568": ["stench", "sticky-hold"],   # Trubbish
	"0570": ["illusion"],                # Zorua
	"0571": ["illusion"],                # Zoroark
	# batch 3
	"0584": ["ice-body", "snow-warning"],    # Vanilluxe
	"0597": ["iron-barbs"],                  # Ferroseed
	"0598": ["iron-barbs"],                  # Ferrothorn
	"0602": ["levitate"],                    # Tynamo
	"0603": ["levitate"],                    # Eelektrik
	"0604": ["levitate"],                    # Eelektross
	"0605": ["telepathy", "synchronize"],    # Elgyem
	"0606": ["telepathy", "synchronize"],    # Beheeyem
	"0613": ["snow-cloak", "slush-rush"],    # Cubchoo
	"0628": ["keen-eye", "sheer-force"],     # Braviary
	"0629": ["big-pecks", "overcoat"],       # Vullaby
	"0633": ["hustle"],                      # Deino
	"0634": ["hustle"],                      # Zweilous
	"0638": ["justified"],                   # Cobalion
	"0639": ["justified"],                   # Terrakion
	"0640": ["justified"],                   # Virizion
	"0641": ["prankster"],                   # Tornadus
	"0642": ["prankster"],                   # Thundurus
	"0643": ["turboblaze"],                  # Reshiram
	"0644": ["teravolt"],                    # Zekrom
	"0645": ["sand-force"],                  # Landorus
	"0646": ["pressure"],                    # Kyurem
	"0647": ["justified"],                   # Keldeo
	"0648": ["serene-grace"],                # Meloetta
	"0649": ["download"],                    # Genesect
	# batch 4
	"0650": ["overgrow"],                    # Chespin
	"0651": ["overgrow"],                    # Quilladin
	"0652": ["overgrow"],                    # Chesnaught
	"0653": ["blaze"],                       # Fennekin
	"0654": ["blaze"],                       # Braixen
	"0655": ["blaze"],                       # Delphox
	"0661": ["big-pecks"],                   # Fletchling
	"0662": ["flame-body"],                  # Fletchinder
	"0663": ["flame-body"],                  # Talonflame
	"0665": ["shed-skin"],                   # Spewpa
	"0669": ["flower-veil"],                 # Flabébé
	"0670": ["flower-veil"],                 # Floette
	"0671": ["flower-veil"],                 # Florges
	"0672": ["sap-sipper"],                  # Skiddo
	"0673": ["sap-sipper"],                  # Gogoat
	"0677": ["keen-eye", "infiltrator"],     # Espurr
	"0678": ["keen-eye", "infiltrator"],     # Meowstic
	"0679": ["no-guard"],                    # Honedge
	"0680": ["no-guard"],                    # Doublade
	"0681": ["stance-change"],               # Aegislash
	"0682": ["healer"],                      # Spritzee
	"0683": ["healer"],                      # Aromatisse
	"0684": ["sweet-veil"],                  # Swirlix
	"0685": ["sweet-veil"],                  # Slurpuff
	"0688": ["tough-claws", "sniper"],       # Binacle
	# batch 5
	"0689": ["tough-claws", "sniper"],       # Barbaracle
	"0691": ["poison-point", "poison-touch"], # Dragalge
	"0696": ["strong-jaw"],                  # Tyrunt
	"0697": ["strong-jaw"],                  # Tyrantrum
	"0698": ["refrigerate"],                 # Amaura
	"0699": ["refrigerate"],                 # Aurorus
	"0702": ["cheek-pouch", "pickup"],       # Dedenne
	"0707": ["prankster"],                   # Klefki
	"0715": ["frisk", "infiltrator"],        # Noivern
	"0716": ["fairy-aura"],                  # Xerneas
	"0717": ["dark-aura"],                   # Yveltal
	"0718": ["aura-break"],                  # Zygarde
	"0719": ["clear-body"],                  # Diancie
	"0720": ["magician"],                    # Hoopa
	"0722": ["overgrow"],                    # Rowlet
	"0723": ["overgrow"],                    # Dartrix
	"0724": ["overgrow"],                    # Decidueye
	"0737": ["battery"],                     # Charjabug
	"0741": ["dancer"],                      # Oricorio
	"0744": ["keen-eye", "vital-spirit"],    # Rockruff
	"0746": ["schooling"],                   # Wishiwashi
	"0749": ["own-tempo", "stamina"],        # Mudbray
	"0750": ["own-tempo", "stamina"],        # Mudsdale
	"0751": ["water-bubble"],                # Dewpider
	"0752": ["water-bubble"],                # Araquanid
	# batch 6
	"0759": ["fluffy", "klutz"],             # Stufful
	"0760": ["fluffy", "klutz"],             # Bewear
	"0764": ["flower-veil", "triage"],       # Comfey
	"0767": ["wimp-out"],                    # Wimpod
	"0768": ["emergency-exit"],              # Golisopod
	"0771": ["innards-out"],                 # Pyukumuku
	"0772": ["battle-armor"],                # Type: Null
	"0773": ["rks-system"],                  # Silvally
	"0774": ["shields-down"],                # Minior
	"0778": ["disguise"],                    # Mimikyu
	"0781": ["steelworker"],                 # Dhelmise
	"0785": ["electric-surge"],              # Tapu Koko
	"0786": ["psychic-surge"],               # Tapu Lele
	"0787": ["grassy-surge"],                # Tapu Bulu
	"0788": ["misty-surge"],                 # Tapu Fini
	"0789": ["unaware"],                     # Cosmog
	"0790": ["sturdy"],                      # Cosmoem
	"0791": ["full-metal-body"],             # Solgaleo
	"0792": ["shadow-shield"],               # Lunala
	"0793": ["beast-boost"],                 # Nihilego
	"0794": ["beast-boost"],                 # Buzzwole
	"0795": ["beast-boost"],                 # Pheromosa
	"0796": ["beast-boost"],                 # Xurkitree
	"0797": ["beast-boost"],                 # Celesteela
	"0798": ["beast-boost"],                 # Kartana
	# batch 7
	"0799": ["beast-boost"],                 # Guzzlord
	"0800": ["prism-armor"],                 # Necrozma
	"0801": ["soul-heart"],                  # Magearna
	"0803": ["beast-boost"],                 # Poipole
	"0804": ["beast-boost"],                 # Naganadel
	"0805": ["beast-boost"],                 # Stakataka
	"0806": ["beast-boost"],                 # Blacephalon
	"0807": ["volt-absorb"],                 # Zeraora
	"0808": ["magnet-pull"],                 # Meltan
	"0810": ["overgrow"],                    # Grookey
	"0811": ["overgrow"],                    # Thwackey
	"0812": ["overgrow"],                    # Rillaboom
	"0813": ["blaze"],                       # Scorbunny
	"0814": ["blaze"],                       # Raboot
	"0815": ["blaze"],                       # Cinderace
	"0819": ["cheek-pouch"],                 # Skwovet
	"0820": ["cheek-pouch"],                 # Greedent
	"0821": ["keen-eye", "unnerve"],         # Rookidee
	"0822": ["keen-eye", "unnerve"],         # Corvisquire
	"0823": ["pressure", "unnerve"],         # Corviknight
	"0827": ["run-away", "unburden"],        # Nickit
	"0828": ["run-away", "unburden"],        # Thievul
	"0831": ["fluffy", "run-away"],          # Wooloo
	"0832": ["fluffy", "steadfast"],         # Dubwool
	"0835": ["ball-fetch"],                  # Yamper
	# batch 8
	"0836": ["strong-jaw"],                  # Boltund
	"0840": ["ripen", "gluttony"],           # Applin
	"0845": ["gulp-missile"],                # Cramorant
	"0846": ["swift-swim"],                  # Arrokuda
	"0847": ["swift-swim"],                  # Barraskewda
	"0849": ["punk-rock", "plus"],           # Toxtricity
	"0854": ["weak-armor"],                  # Sinistea
	"0855": ["weak-armor"],                  # Polteageist
	"0859": ["prankster", "frisk"],          # Impidimp
	"0860": ["prankster", "frisk"],          # Morgrem
	"0861": ["prankster", "frisk"],          # Grimmsnarl
	"0863": ["battle-armor", "tough-claws"], # Perrserker
	"0864": ["weak-armor"],                  # Cursola
	"0867": ["wandering-spirit"],            # Runerigus
	"0872": ["shield-dust"],                 # Snom
	"0873": ["shield-dust"],                 # Frosmoth
	"0874": ["power-spot"],                  # Stonjourner
	"0875": ["ice-face"],                    # Eiscue
	"0876": ["inner-focus", "synchronize"],  # Indeedee
	"0877": ["hunger-switch"],               # Morpeko
	"0884": ["light-metal", "heavy-metal"],  # Duraludon
	"0888": ["intrepid-sword"],              # Zacian
	"0889": ["dauntless-shield"],            # Zamazenta
	"0891": ["inner-focus"],                 # Kubfu
	"0892": ["unseen-fist"],                 # Urshifu
	"0894": ["transistor"],                  # Regieleki
	"0895": ["dragons-maw"],                 # Regidrago
	"0896": ["chilling-neigh"],              # Glastrier
	"0897": ["grim-neigh"],                  # Spectrier
	"0898": ["unnerve"],                     # Calyrex
	# batch 9
	"0901": ["guts", "bulletproof"],         # Ursaluna
	"0902": ["swift-swim", "adaptability"],  # Basculegion
	"0903": ["pressure", "unburden"],        # Sneasler
	"0926": ["own-tempo"],                   # Fidough
	"0927": ["well-baked-body"],             # Dachsbun
	"0930": ["seed-sower"],                  # Arboliva
	"0932": ["purifying-salt", "sturdy"],    # Nacli
	"0933": ["purifying-salt", "sturdy"],    # Naclstack
	"0934": ["purifying-salt", "sturdy"],    # Garganacl
	"0936": ["flash-fire"],                  # Armarouge
	"0937": ["flash-fire"],                  # Ceruledge
	"0946": ["wind-rider"],                  # Bramblin
	"0948": ["mycelium-might"],              # Toedscool
	"0955": ["anticipation", "frisk"],       # Flittle
	"0961": ["gooey", "rattled"],            # Wugtrio
	"0964": ["zero-to-hero"],                # Palafin
	"0965": ["overcoat"],                    # Varoom
	"0969": ["toxic-debris"],                # Glimmet
	"0970": ["toxic-debris"],                # Glimmora
	"0971": ["pickup"],                      # Greavard
	"0972": ["sand-rush"],                   # Houndstone
	"0976": ["mold-breaker"],                # Veluza
	"0982": ["serene-grace", "run-away"],    # Dudunsparce
	"0983": ["defiant", "supreme-overlord"], # Kingambit
	"0984": ["protosynthesis"],              # Great Tusk
	"0985": ["protosynthesis"],              # Scream Tail
	"0987": ["protosynthesis"],              # Flutter Mane
	"0988": ["protosynthesis"],              # Slither Wing
	"0989": ["protosynthesis"],              # Sandy Shocks
	"0990": ["quark-drive"],                 # Iron Treads
	"0991": ["quark-drive"],                 # Iron Bundle
	"0992": ["quark-drive"],                 # Iron Hands
	"0994": ["quark-drive"],                 # Iron Moth
	"0995": ["quark-drive"],                 # Iron Thorns
	"1000": ["good-as-gold"],                # Gholdengo
	"1003": ["vessel-of-ruin"],              # Ting-Lu
	"1004": ["beads-of-ruin"],               # Chi-Yu
	"1005": ["protosynthesis"],              # Roaring Moon
	"1006": ["quark-drive"],                 # Iron Valiant
	"1007": ["orichalcum-pulse"],            # Koraidon
	"1009": ["protosynthesis"],              # Walking Wake
	"1010": ["quark-drive"],                 # Iron Leaves
	"1015": ["toxic-chain"],                 # Munkidori
	"1016": ["toxic-chain"],                 # Fezandipiti
	"1017": ["defiant"],                     # Ogerpon
	"1019": ["supersweet-syrup", "regenerator"], # Hydrapple
	"1020": ["protosynthesis"],              # Gouging Fire
	"1021": ["protosynthesis"],              # Raging Bolt
	"1024": ["tera-shift"],                  # Terapagos
	"1025": ["poison-puppeteer"],            # Pecharunt
}

## Main-series hidden abilities (PokeAPI pokemon_abilities.csv, is_hidden).
const HIDDEN := {
	"0408": ["sheer-force"], "0409": ["sheer-force"], "0410": ["soundproof"], "0411": ["soundproof"],
	"0416": ["unnerve"], "0427": ["limber"], "0445": ["rough-skin"], "0446": ["gluttony"], "0447": ["prankster"], "0448": ["justified"],
	"0461": ["pickpocket"], "0465": ["regenerator"], "0468": ["super-luck"], "0475": ["justified"],
	"0478": ["cursed-body"], "0483": ["telepathy"], "0484": ["telepathy"],
	"0487": ["telepathy"], "0498": ["thick-fat"], "0499": ["thick-fat"], "0500": ["reckless"], "0524": ["sand-force"], "0525": ["sand-force"], "0530": ["mold-breaker"], "0531": ["klutz"], "0537": ["water-absorb"], "0541": ["overcoat"], "0547": ["chlorophyll"], "0568": ["aftermath"],
	"0584": ["weak-armor"], "0598": ["anticipation"], "0605": ["analytic"], "0606": ["analytic"], "0613": ["rattled"], "0628": ["defiant"], "0629": ["weak-armor"], "0641": ["defiant"], "0642": ["defiant"], "0645": ["sheer-force"],
	"0650": ["bulletproof"], "0651": ["bulletproof"], "0652": ["bulletproof"], "0653": ["magician"], "0654": ["magician"], "0655": ["magician"], "0661": ["gale-wings"], "0662": ["gale-wings"], "0663": ["gale-wings"], "0665": ["friend-guard"], "0669": ["symbiosis"], "0670": ["symbiosis"], "0671": ["symbiosis"], "0672": ["grass-pelt"], "0673": ["grass-pelt"], "0677": ["own-tempo"], "0678": ["prankster"], "0682": ["aroma-veil"], "0683": ["aroma-veil"], "0684": ["unburden"], "0685": ["unburden"], "0688": ["pickpocket"],
	"0689": ["pickpocket"], "0691": ["adaptability"], "0696": ["sturdy"], "0697": ["rock-head"], "0698": ["snow-warning"], "0699": ["snow-warning"], "0702": ["plus"], "0707": ["magician"], "0715": ["telepathy"], "0722": ["long-reach"], "0723": ["long-reach"], "0724": ["long-reach"], "0744": ["steadfast"], "0749": ["inner-focus"], "0750": ["inner-focus"], "0751": ["water-absorb"], "0752": ["water-absorb"],
	"0759": ["cute-charm"], "0760": ["unnerve"], "0764": ["natural-cure"], "0771": ["unaware"], "0785": ["telepathy"], "0786": ["telepathy"], "0787": ["telepathy"], "0788": ["telepathy"],
	"0810": ["grassy-surge"], "0811": ["grassy-surge"], "0812": ["grassy-surge"], "0813": ["libero"], "0814": ["libero"], "0815": ["libero"], "0819": ["gluttony"], "0820": ["gluttony"], "0821": ["big-pecks"], "0822": ["big-pecks"], "0823": ["mirror-armor"], "0827": ["stakeout"], "0828": ["stakeout"], "0831": ["bulletproof"], "0832": ["bulletproof"], "0835": ["rattled"],
	"0836": ["competitive"], "0840": ["bulletproof"], "0846": ["propeller-tail"], "0847": ["propeller-tail"], "0849": ["technician"], "0854": ["cursed-body"], "0855": ["cursed-body"], "0859": ["pickpocket"], "0860": ["pickpocket"], "0861": ["pickpocket"], "0863": ["steely-spirit"], "0864": ["perish-body"], "0872": ["ice-scales"], "0873": ["ice-scales"], "0876": ["psychic-surge"], "0884": ["stalwart"],
	"0901": ["unnerve"], "0902": ["mold-breaker"], "0903": ["poison-touch"], "0926": ["klutz"], "0927": ["aroma-veil"], "0930": ["harvest"], "0932": ["clear-body"], "0933": ["clear-body"], "0934": ["clear-body"], "0936": ["weak-armor"], "0937": ["weak-armor"], "0946": ["infiltrator"], "0955": ["speed-boost"], "0961": ["sand-veil"], "0965": ["slow-start"], "0969": ["corrosion"], "0970": ["corrosion"], "0971": ["fluffy"], "0972": ["fluffy"], "0976": ["sharpness"], "0982": ["rattled"], "0983": ["pressure"], "1015": ["frisk"], "1016": ["technician"], "1019": ["sticky-hold"],
}

static func apply(species: Dictionary) -> void:
	for k in ABILITIES:
		if species.has(k):
			species[k]["ab"] = (ABILITIES[k] as Array).duplicate()
	for k in HIDDEN:
		if species.has(k):
			species[k]["hab"] = (HIDDEN[k] as Array).duplicate()
