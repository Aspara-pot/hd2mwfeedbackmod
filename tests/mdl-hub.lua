-- HD2-Addon: mods/codex/hd2_data_hub
-- HD2 Data Hub 0.7.0 (game VM entry, MDL3). Public API: the global table HD2Data (api level 1).
--
-- One shared, self-maintained source of game data for other mods. Game build 25988413 decodes its code pages only
-- when they run, so a mod can no longer find anything by reading code; the hub ships chains (global -> pointer ->
-- table -> row) that were baked offline from the recovered dump and re-verified there (tools/bake_profile.py). At
-- run time it only reads data, from a native MDL3 owner ('hd2data'). Consumers just read:
--
--   local D = rawget(_G, 'HD2Data')          -- resolve lazily (load order is not guaranteed)
--   if D and D.ready() then
--       local me = D.player()                -- nil until the first step after the first call
--       if me then print(me.health, me.health_max, me.weapon and me.weapon.rounds) end
--   end
--   D.on('entity_killed', function(e) if e.local_killer then ... end end, {owner = 'mods/me/my_mod'})
--
-- Full reference: API_zh.md in the package. Needs MDL3 3.0.0-dev.9+ (native host 0.4.0).
if rawget(_G, 'HD2Data') then return end
local VERSION = '0.7.0'
local DEBUG = false
local HOST = {
    hdh_profile = [==[
-- HD2 Data Hub 0.7.0: baked chain profiles by build identity (tools/bake_profile.py, verified); generated
return {["6AD7C05D:03382000:6AD78C0D"]={["build"]="25988413",["events"]={["corpses"]={["count"]=24,["descriptors"]=64,["global"]=47061720,["origin"]=60,["records"]=72,["stride"]=72},["destruction"]={["count"]=12,["descriptors"]=16432,["flags"]=8,["global"]=47060736,["holes"]={["095686275A113614"]="shrieker",["0DF874E208040D2F"]="base",["36CC8EAD2BB18D78"]="hiveguard",["3A2CEF12ED32A088"]="bile_titan",["4776A1CF3F19A13B"]="stalker",["7E4C6B45BCC45C3F"]="warrior_captive",["8901F188DB366B4B"]="scavenger",["8C31B749759CBD61"]="warrior",["97DD3178E9F0AB70"]="prowler",["9B58C95349D051F9"]="spitter",["9D8632A79C2D9789"]="warrior_tutorial",["B6A181ADCF547AEB"]="warrior_ceiling",["BC2AF8548C6D5E06"]="hunter",["D666AA61D804D311"]="scavenger_captive",["F78BF0FF5C62140D"]="boomer"},["levelUnit"]={["method"]=2730144,["methodBytes"]="488d4148c3",["sceneGraphOffset"]=72,["vtable"]=24202960},["maxInstances"]=1024,["records"]=810872,["stage"]=7,["stride"]=12,["unit"]=0,["world"]=48400248,["worldIndex"]=24624},["engine"]={["entities"]=29076544,["indexMask"]=4194303,["poses"]=40,["sceneGraphMethod"]=2675616,["sceneGraphMethodBytes"]="488d4160c3",["sceneGraphOffset"]=96,["sceneGraphSlot"]=232,["translation"]=48,["unitCount"]=152,["unitGenerations"]=160,["unitId"]=8,["unitObjects"]=136,["unitVtable"]=24202096,["units"]=28014328},["entities"]={["descriptorEntity"]=8,["descriptorStride"]=24,["descriptors"]=15944160,["global"]=47071672,["map"]=15845752,["none"]=48495260},["explosion"]={["capacity"]=256,["count"]=32,["entry"]=40,["entryCreditor"]=24,["entryOwner"]=20,["entrySource"]=16,["entryType"]=12,["kicked"]=36,["perFrame"]=8,["queue"]=48400296,["settingsTable"]=51938432,["stride"]=152,["typeBound"]=425},["health"]={["buckets"]=4144,["capacity"]=4112,["descriptor"]={["entity"]=8,["flags"]=20,["goid"]=16,["size"]=24,["type"]=0,["unit"]=12},["descriptors"]=4168,["extArray"]=4192,["extFields"]={["maxHealth"]=20},["extStride"]=28,["global"]=47061048,["hashCapacity"]=4152,["hashEmpty"]=4156,["hashMultiplier"]=4160,["header"]=4112,["headerSize"]=88,["live"]=4128,["record"]={["downCreditor"]=80,["downDealer"]=72,["downOwner"]=68,["health"]=20,["lastCreditor"]=56,["lastOwner"]=48,["life"]=412,["sinceDamage"]=420},["records"]=4184,["stride"]=440},["playerAvatars"]={["avatarId"]=936,["avatarIdStride"]=32,["entities"]=47071672,["entityBase"]=15944168,["entityStride"]=24,["lifecycle"]=736,["lifecycleNames"]={["2"]="waiting_for_respawn",["3"]="spawned"},["lifecycleStride"]=56,["mapCapacity"]=15878552,["mapEmpty"]=15878556,["mapMultiplier"]=15878560,["mapSlots"]=15878544,["noNetworkId"]=32767},["players"]={["count"]=132,["descriptorEntity"]=8,["descriptors"]=232,["global"]=47060504,["localPeer"]=45976,["localUser"]=48464424,["maxPlayers"]=4,["peerStride"]=56,["peers"]=712},["state"]={["descriptorEntity"]=8,["descriptorFlags"]=20,["game"]=47060232,["gameMode"]=47061072,["gameModeCount"]=8,["gameModeDescriptor"]=56,["gameModeType"]=64,["mission"]=4,["modeNames"]={"None","Mission","Horde","Opportunity","Tutorial","Blitz","Gloom","Infiltration"},["names"]={"None","Splash","TitleScreen","Ship","Mission","PrepareShip","PrepareMission","PrepareTestLevel","PrepareDebugMission"},["state"]=705180},["stats"]={["entryStride"]=20,["entryValue"]=4,["indexCapacity"]=228704,["indexEmpty"]=228708,["indexMultiplier"]=228712,["indexSlots"]=228696,["keys"]={["dealt_damage"]=1551509808,["dealt_kills"]=3566519756,["projectiles_fired"]=1448579290,["projectiles_hit"]=2306495825,["received_deaths"]=2641135157},["maxPlayers"]=4,["recordBase"]=228760,["recordStride"]=40,["score"]=47062176,["sourceBlocks"]=64,["sourceEntries"]=8,["sourceEntryCount"]=16,["sourceStride"]=328,["sources"]=24,["tableCapacity"]=8,["tableEmpty"]=12,["tableEntries"]=0,["tableMultiplier"]=16},["wielder"]={["slotCount"]=5,["slotStride"]=80,["slots"]=96,["stride"]=464,["wielder"]=47062992,["wielderHash"]=48}},["identity"]={["exe"]={["size"]=44032000,["stamp"]=1792510989},["game"]={["size"]=54009856,["stamp"]=1792524381}},["player"]={["aim"]={["aimingBit"]=18,["blockBit"]=44,["camera"]=48400336,["cameraAim"]=5535912,["cameraAimStride"]=120,["cameraForward"]=28,["cameraPos"]=60,["depth"]=236,["flags"]=5499024,["frozen"]=5494962,["impact"]=12,["screen"]=228,["target"]=0,["weaponData"]=47062688,["weaponDataMap"]=48,["weaponDataRows"]=88,["weaponDataStride"]=1008},["backpacks"]={["attach"]={["global"]=47061064,["map"]=24,["parent"]=0,["rows"]=56,["stride"]=172},["controller"]={["active"]=0,["global"]=47061440,["map"]=24,["rows"]=64,["shield"]=4,["stride"]=8},["deposit"]={["drone"]=4},["displacement"]={["cfg"]={["base"]=32,["buckets"]=2,["map"]=96,["registry"]=15812560,["rows"]=160,["stride"]=632},["global"]=47062152,["heat"]=80,["map"]=32,["s"]={["cool"]=152,["perWarp"]=148,["warn"]=144}},["explosive"]={["f"]={["armed"]=24,["detonated"]=1,["fuse"]=28,["started"]=32},["global"]=47061208,["l"]={["remaining"]=8,["running"]=1},["local"]=96,["localStride"]=64,["map"]=56,["sync"]=104,["syncStride"]=64},["jumppack"]={["active"]=0,["cfg"]={["base"]=96,["buckets"]=6,["map"]=96,["registry"]=15812480,["rows"]=160,["stride"]=280},["global"]=47062392,["map"]=32,["s"]={["hover"]=153},["state"]=80,["stateStride"]=5,["thrust"]=4},["mount"]={["count"]=0,["global"]=47060456,["ids"]=4,["map"]=32,["max"]=5,["sync"]=80,["syncStride"]=24},["recharge"]={["cfg"]={["base"]=96,["buckets"]=6,["map"]=88,["registry"]=15811136,["rows"]=152,["stride"]=4},["global"]=47061272,["map"]=32,["s"]={["max"]=0},["value"]=72},["shield"]={["cfg"]={["base"]=480,["buckets"]=30,["map"]=104,["registry"]=15811096,["rows"]=168,["stride"]=344},["f"]={["broken"]=2,["enabled"]=0,["recharging"]=3,["up"]=1,["value"]=4},["global"]=47060952,["l"]={["delay"]=76},["local"]=80,["localStride"]=136,["map"]=48,["s"]={["delayBreak"]=92,["delayHit"]=88,["max"]=76,["rate"]=96},["sync"]=88,["syncStride"]=20}},["balls"]={["activated"]=44,["beacon"]=28,["capacity"]=40,["descEntity"]=8,["descFlags"]=20,["descNetwork"]=16,["descriptors"]=96,["global"]=47061088,["index"]=12,["live"]=52,["owned"]=56,["rowStride"]=64,["rows"]=120,["target"]=16,["thrower"]=48},["buffs"]={["boosters"]={["count"]=21,["grant"]=4,["hash"]=0,["loc"]=16,["stride"]=56,["table"]=46883392},["history"]={["booster"]=360,["count"]=186368,["global"]=48464264,["inactive"]=40,["peer"]=0,["received"]=44,["stride"]=5824},["status"]={["e"]={["duration"]=16,["elapsed"]=12,["intensity"]=24,["linger"]=8,["slot"]=4,["stacks"]=28,["type"]=0},["entries"]=1328,["entryMax"]=45,["entryStride"]=48,["global"]=47060944,["live"]=4804,["map"]=4816,["maskStride"]=4712,["masks"]=4856,["refs"]=4840,["slots"]=8,["stacks"]=128,["timerCount"]=8,["timerStride"]=3560,["timers"]=4848,["types"]=74},["team"]={["global"]=47061744,["list"]=20,["slots"]=4}},["getters"]={["capacity"]=7662544,["grenades_max"]=10222048,["mags"]=7665376,["mags_max"]=7665968,["rounds"]=7660864,["stims_max"]=10222368},["health"]={["current"]=20,["ext"]=48,["extStride"]=28,["global"]=47061048,["life"]=412,["max"]=20,["recordEntity"]=8,["recordUnit"]=12,["records"]=24,["rows"]=40,["stride"]=440,["table"]=4144},["inventory"]={["category"]=28,["global"]=47061224,["grenades"]=0,["heldSlot"]={["1"]=0,["2"]=4,["3"]=8,["4"]=16,["5"]=16,["6"]=12},["override"]={["category"]=5496020,["descriptors"]=272,["flag"]=20,["global"]=47062752,["map"]=248,["stride"]=4672},["rowStride"]=48,["rows"]=80,["slotNames"]={["0"]="primary",["12"]="slot_0C",["16"]="held_item",["4"]="secondary",["8"]="support"},["stims"]=4,["sync"]=88,["syncStride"]=8,["table"]=40},["lobby"]={["browser"]=127024,["hostPeer"]=45992,["lm"]={["active"]=7078,["count"]=7088,["handle"]=0,["memberMax"]=4,["members"]=7000,["propCount"]=27,["propStride"]=257,["props"]=56,["ready"]=3,["state"]=7084},["localPeer"]=45976,["manager"]=119928,["mode"]={["a"]=47060216,["aOff"]=40,["b"]=47063064,["bOff"]=9},["players"]=91024,["search"]={["array"]=160,["cap"]=156,["count"]=152,["keyLen"]=13,["keys"]=28,["max"]=50,["owner"]=0,["propCount"]=24,["propMax"]=30,["refreshing"]=176,["size"]=2344,["valueLen"]=64,["values"]=418},["session"]=48464424},["names"]={["count"]=8,["global"]=48464400,["name"]=8,["nameMax"]=129,["peer"]=0,["stride"]=192},["pool"]={["combo"]={["base"]=224,["slotCount"]=4,["slotN"]=8,["slotStride"]=12,["slotsEnd"]=96,["stride"]=280,["techMax"]=240,["techMin"]=236,["techWeightStride"]=8,["techWeights"]=160},["diff"]={["fallback"]={["bots"]=600,["default"]=564,["illuminate"]=636,["x"]=32},["picks"]=272,["pool"]={["bots"]=372,["default"]=276,["illuminate"]=468,["onlyIfEmpty"]=8,["stride"]=12,["weight"]=4},["stride"]=816,["table"]=46416512,["tech"]=236},["effdef"]={["category"]=4,["coef"]=44,["count"]=53248,["global"]=48464080,["key2"]=8,["stride"]=52,["subtype"]=36,["subtypeGroup"]=2,["type"]=24,["typeTag"]=13,["value"]=28},["effq"]={["catCombos"]=72,["catTags"]=40,["max"]=128},["entry"]={["difficulty"]=60,["difficultyKey"]=60,["flag40"]=64,["missionId"]=44,["opIndex"]=40,["seed"]=52,["template"]=48},["flags"]={["gateA"]=4365,["gateB"]=4377,["global"]=47060232},["glist"]={["count"]=11392,["entriesFixed"]=32,["entryStride"]=356,["global"]=48464504,["itemCount"]=80,["itemStride"]=16,["itemTypeCoef"]=15,["itemTypeTag"]=17,["itemValue"]=4,["maxValues"]=32,["required"]=92,["scope"]=84,["target"]=88},["gmod"]={["idCount"]=2348,["ids"]=2336,["planetCount"]=2480,["planets"]=2352},["hash"]={["cullSeed0"]=3781555287,["cullSeed1"]=3964548889,["maxDiffSeed0"]=2938211500,["maxDiffSeed1"]=4205559465,["mul"]=1540483477,["shift"]=24},["m"]={["difficulty"]=17,["race"]=16,["seed"]=8},["map"]={["dst"]=16,["prio"]=40,["rounds"]=5,["src"]=8,["stride"]=48,["tag"]=0,["techMax"]=36,["techMin"]=32},["maxDiff"]={["default"]=10},["obj"]={["count"]=153,["entitiesN"]=8,["entitiesOfFirst"]=46825352,["stride"]=160,["table"]=46825264},["op"]={["missionCount"]=84,["missionIdx"]=85,["planet"]=16,["region"]=24,["status"]=72,["type"]=28,["typeMax"]=14,["valid"]=52},["planner"]={["set"]=102044,["tech"]=102028},["regionObj"]={["count"]=96,["list"]=88},["regionType"]={["table"]=46800704},["roster"]={["bots"]=33474304,["bugs"]=33474480,["combos0"]=32,["combos0N"]=40,["combos7"]=144,["combos7N"]=152,["illuminate"]=33485696,["map"]=16,["mapN"]=24,["neutral"]=33473264,["neutralCount"]=27,["neutralRows"]=46715504,["rowCount"]=8,["rowStride"]=128},["row"]={["entity"]=8,["forced"]=120,["tagsAny"]=88,["tagsExclRel"]=16,["weights"]=48},["session"]={["gate"]=92142,["global"]=48464424},["set"]={["cap"]=16,["count"]=64},["settings"]={["cap"]=8,["empty"]=12,["entryStrideA"]=3,["entryStrideB"]=16,["global"]=48464168,["mult"]=16,["result"]=8,["retType"]=12,["retValue"]=16,["tableA"]=73848,["tableB"]=49232,["typeInt"]=6},["state"]={["template"]=58},["tmpl"]={["category"]=52,["categorySpecial"]=2,["exclude"]=20,["excludeN"]=8,["missionCategory"]=52,["objN"]=32,["objStride"]=24,["objectives"]=51571600,["race"]=8,["specialKey"]=864,["specialTag"]=1101324148,["stride"]=896,["table"]=51571536},["typeMod"]={["stride"]=80,["table"]=33341328},["vocab"]={["count"]=35,["table"]=33987920},["w2"]={["events"]={["count"]=494868,["idCount"]=494732,["ids"]=494700,["planet"]=494696,["stride"]=44},["gmods"]={["base"]=470104,["count"]=490072,["stride"]=2496},["planetFx"]={["count"]=287080,["ids"]=286952},["planetFxStride"]=304,["planetRow"]={["effCount"]=200,["effIds"]=184},["planetRowStride"]=280,["region"]={["key"]=8},["regionCount"]=155672,["regionStride"]=24,["regions"]=143384},["war"]={["curOpRow"]=1548960,["curPlanet"]=1548952,["curPlanetW2"]=495200,["entries"]=1022480,["entryCount"]=1047560,["entryStride"]=76,["global"]=48464416,["opMax"]=110,["opRows"]=1012352,["opStride"]=92,["planetCount"]=1197132,["planetDisabled"]=1053956,["planetOwnerA"]=1340540,["planetOwnerB"]=1340568,["planetStride2"]=304,["regionKeyCount"]=2066712,["regionKeys"]=2066704,["regionObjs"]=2066696,["w2"]=1053752}},["squadAmmo"]={["heat"]={["sinksMax"]=92},["inventory"]={["grenades"]=0,["stims"]=4,["stock"]=88,["stockStride"]=8},["magazine"]={["cfg"]={["base"]=8832,["buckets"]=552,["map"]=96,["registry"]=15810384,["rows"]=160,["stride"]=160},["f"]={["chamber"]=8,["mags"]=0,["rounds"]=4},["global"]=47060984,["map"]=32,["s"]={["capacity"]=136,["chambered"]=156,["magsMax"]=148},["sync"]=80,["syncStride"]=12},["modifier"]={["count"]=0,["global"]=47062144,["ids"]=4,["magStat"]=12,["map"]=24,["rows"]=64,["stride"]=56,["values"]=32},["rounds"]={["cfg"]={["base"]=800,["buckets"]=50,["map"]=104,["registry"]=15811296,["rows"]=168,["stride"]=136},["f"]={["ammoType"]=4,["chamber"]=16,["mags"]=0,["roundsA"]=8,["roundsB"]=12},["global"]=47062704,["map"]=40,["s"]={["capA"]=72,["capA2"]=96,["capB"]=76,["capB2"]=100,["chambered"]=104,["magsMax"]=80,["magsStep"]=92,["typeA"]=64,["typeB"]=68},["sync"]=88,["syncStride"]=20},["weapons"]={["flagStride"]=40,["flags"]=80,["refs"]=64}},["stratagems"]={["arrival"]=32,["clock"]=47060216,["clockNow"]=24,["cooldownEnd"]=24,["count"]=1984,["descriptor"]={["callIn"]=84,["category"]=60,["codeCount"]=72,["codes"]=64,["cooldown"]=104,["cooldownType"]=148,["flags1"]=128,["id"]=4,["uses"]=80},["descriptorCount"]=154,["descriptors"]=51933408,["entries"]=448,["entryStride"]=48,["granted"]=9,["history"]=48464264,["lastUsed"]=16,["maxEntries"]=16,["maxRecords"]=32,["nameTable"]=33937584,["names"]={["0"]="None",["1"]="DropoffTank",["10"]="DropoffCombatWalker_Autocannon",["100"]="FafMissileLauncherHelghast",["101"]="EmergencyExtractionBeacon",["102"]="Expendable_Machinegun",["103"]="Melee_Sledge_Hammer",["104"]="AmmoBackpack",["105"]="MobileCommsRelay",["106"]="CarpetBomb",["107"]="TurretTesla",["108"]="DropoffFrv",["109"]="OrbitalNapalmBarrage",["11"]="RaiseFlag",["110"]="OrbitalLaser",["111"]="Scrambler",["112"]="AmmoRack_PresidentReward",["113"]="Minigun",["114"]="ImmediateExtractionBeacon",["115"]="Flamethrower",["116"]="harpoon_gun",["117"]="Melee_Flag",["118"]="Drone_Laser_Rifle",["119"]="DropoffSEAFSquad",["12"]="MineDeployer_AntiTank",["120"]="TurretMortar",["121"]="OrbitalShell",["122"]="MineDeployer",["123"]="HellbombBackpack",["124"]="TurretMachinegunGPMG",["125"]="SpireSterilizer",["126"]="CallInDestroyer",["127"]="ReinforcementBeacon",["128"]="OrbitalBarrage",["129"]="EagleAirstrikeGas",["13"]="LightMachinegun",["130"]="BeltFedGrenadeLauncher",["131"]="UploadDiscovery",["132"]="DrillingCharge",["133"]="Recoilless",["134"]="GrenadeLauncherTactical",["135"]="Nuke",["136"]="EagleAirstrikeNapalm",["137"]="JumppackBackpack",["138"]="DropoffFrv_Flamer",["139"]="OrbitalStrike",["14"]="C4",["140"]="TurretAutocannon",["141"]="DropoffSpecialCargoContainer",["142"]="MineDeployer_IncendiaryMines",["143"]="EagleRocket",["144"]="Sniper",["145"]="OrbitalConfetti",["146"]="Drone_GASPROJECTOR",["147"]="JumppackBackpack_PresidentReward",["148"]="TurretManned",["149"]="SOSBeacon",["15"]="LATOneshot_Booster",["150"]="EagleMissile",["151"]="LATOneshot",["152"]="Extract",["153"]="LaserPulseCannon",["16"]="ExpendableMassiveRocketLauncher",["17"]="BugThumper",["18"]="EagleAirstrike",["19"]="SeismicProbe",["2"]="Drone_Stun",["20"]="MedicBackpack_PresidentReward",["21"]="OrbitalWalkingBarrage",["22"]="EnergyShield",["23"]="TurretLaserCannon",["24"]="DisplacementBackpack",["25"]="AutomaticCannon",["26"]="DropoffFrv_Supply",["27"]="DropoffCombatWalker",["28"]="SniperRifleDuo",["29"]="SEAF_Gun",["3"]="EagleBomb",["30"]="DarkFluidBackpack",["31"]="EagleCAS",["32"]="MissionHellbombBackpack",["33"]="Heavy_Mg",["34"]="AmmoRack",["35"]="OrbitalStun",["36"]="EagleStrafe",["37"]="OilRigExtract",["38"]="DropoffCombatWalker_PresidentReward",["39"]="EagleAirstrikeSmoke",["4"]="OrbitalGatlingBarrage",["40"]="ExpendableNapalmLauncher",["41"]="Tutorial_Extract",["42"]="OrbitalGas",["43"]="DropoffHellbomb",["44"]="EnergyShieldBackpack",["45"]="TurretMortar_Staticfield",["46"]="PlasmaBlaster",["47"]="MineDeployer_GasMines",["48"]="TankReloadHE",["49"]="DataJack",["5"]="OrbitalIlluminationFlare",["50"]="EagleFlyBy",["51"]="EagleRearm",["52"]="DropoffTankStorm",["53"]="Melee_Chainsaw_Greatsword",["54"]="TurretMortar_Gas",["55"]="TurretRocket",["56"]="Air_Burst_Rocket_Launcher",["57"]="HoverpackBackpack",["58"]="Railgun",["59"]="Drone_FLAMETHROWER",["6"]="LaserGuidedMissileLauncher",["60"]="OrbitalRailcannon",["61"]="Cover_Grenade_Launcher",["62"]="TankReloadCanister",["63"]="Chem_Gun",["64"]="OrbitalWalkingBarrageSmoke",["65"]="LaserCannon",["66"]="LaserRifleIon",["67"]="TCS03Thumper",["68"]="EagleClusterbombs",["69"]="TurretMachinegun",["7"]="ExtractionBeacon",["70"]="DirectionalEnergyShield",["71"]="ArcThrower",["72"]="TurretRocket_PresidentReward",["73"]="ProspectingDrill",["74"]="DropoffCargoContainer",["75"]="DropoffBugPlug",["76"]="DroneMG",["77"]="OrbitalSmoke",["78"]="FafMissileLauncher",["79"]="CyborgCarryData",["8"]="TurretFlamethrower",["80"]="HealthPackRack",["81"]="ShoulderMountedCamera",["82"]="CarryData",["83"]="GrenadeLauncher",["84"]="Energy_Weapon_Shark",["85"]="Machinegun_PresidentReward",["86"]="OrbitalShot",["87"]="JammedPinata",["88"]="RaiseFlag_no_clear_area",["89"]="RemoteExplosives",["9"]="TurretMannedAntiTank",["90"]="heavy_flamethrower",["91"]="DropoffCombatWalker_Breacher",["92"]="MiniMissile",["93"]="HealthPackRack_PresidentReward",["94"]="DropoffCombatWalkerLumberer",["95"]="Machinegun",["96"]="Tutorial_ReinforcementBeacon",["97"]="DropoffPoisonDrill",["98"]="TankReloadAT",["99"]="BallisticShield"},["peer"]=0,["poolCount"]=16,["poolUses"]=292628,["recordCount"]=186368,["recordStride"]=5824,["reinforceActive"]=8,["reinforceCooldown"]=80,["reinforceType"]=127,["type"]=0,["uses"]=4},["strikes"]={["bombardment"]={["active"]=32,["buckets"]=46,["copies"]=176,["f"]={["areaSize"]=36,["bombInterval"]=8,["bombJitter"]=12,["fireHeight"]=44,["initialDelay"]=0,["numBombs"]=4,["numSalvos"]=24,["salvoInterval"]=28,["salvoJitter"]=32,["speed"]=96,["startDelay"]=128,["startHalf"]=40,["types"]=64,["walkAngle"]=132,["wanderMax"]=20,["wanderMin"]=16},["global"]=47062696,["header"]=736,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["heading"]=20,["perSalvo"]=0,["pos"]=8,["salvoCount"]=4,["seed"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["centre"]=20,["fired"]=0,["projCount"]=76,["projIndex"]=72,["rng"]=32,["salvoTimer"]=16,["salvos"]=12,["shells"]=4,["timer"]=8,["velocity"]=40},["rowStride"]=112,["rows"]=88,["slot"]=15811912,["stride"]=192},["descriptor"]={["payloadCount"]=160,["payloads"]=152},["eagle"]={["active"]=32,["buckets"]=22,["copies"]=176,["f"]={["bombInterval"]=56,["fireDuration"]=52,["pattern"]=20,["payload"]=16,["projectile"]=24,["strafeLength"]=124},["global"]=47060992,["header"]=352,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["attack"]=12,["start"]=0,["stratagem"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["aim"]=84,["position"]=120,["progress"]=196,["state"]=8,["stratagem"]=300,["thrower"]=4},["rowStride"]=312,["rows"]=88,["slot"]=15812928,["stride"]=336},["explosion"]={["inner"]=16,["outer"]=20,["stagger"]=24},["orbital"]={["active"]=72,["buckets"]=4,["copies"]=216,["f"]={["duration"]=460,["projectile"]=532,["searchRadius"]=472,["speed"]=468,["zoneShape"]=484,["zoneSize"]=488},["global"]=47061424,["header"]=64,["override"]=152,["overrideCap"]=160,["overrideEmpty"]=164,["overrideMult"]=168,["owned"]=76,["paramStride"]=44,["params"]=136,["records"]=112,["row"]={["beam"]=0,["origin"]=12,["railTimer"]=976,["startDelay"]=112,["stratagem"]=980,["timeLeft"]=108},["rowStride"]=1024,["rows"]=128,["slot"]=15812832,["stride"]=568},["patterns"]={["count"]=8,["max"]=12,["stride"]=100,["table"]=46429664},["projectiles"]={["explosion"]=144,["speed"]=32,["table"]=51916400},["record"]={["entity"]=8,["flags"]=20,["hash"]=0},["root"]=47071672,["stat"]={["area"]=6,["cap"]=32,["defaults"]=33332832,["empty"]=36,["global"]=47062144,["ids"]=4,["mult"]=40,["rowStride"]=56,["rows"]=64,["slots"]=6,["table"]=24,["values"]=32}},["weaponState"]={["ability"]={["f"]={["active"]=16,["elapsed"]=8,["id"]=0,["speed"]=12},["global"]=47060976,["map"]=24,["rows"]=56,["stride"]=224},["backpackSlot"]=12,["charge"]={["global"]=47062504,["map"]=32,["rows"]=64,["stride"]=40},["deposit"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=96,["registry"]=15811776,["rows"]=160,["stride"]=152},["global"]=47060888,["map"]=32,["refs"]=56,["rows"]=80,["s"]={["max"]=0},["stride"]=8},["flags"]={["rows"]=80,["stride"]=40},["heat"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=104,["registry"]=15812496,["rows"]=168,["stride"]=592},["display"]=80,["displayStride"]=72,["f"]={["charge"]=12,["charging"]=16,["heat"]=4,["locked"]=8,["sinks"]=0,["temperature"]=4},["global"]=47062792,["map"]=40,["refs"]=64,["s"]={["base"]=112,["max"]=96,["overheat"]=104,["unlock"]=100,["warn"]=108},["sync"]=88,["syncStride"]=12},["noEntity"]=48496312,["reload"]={["cfg"]={["base"]=8128,["buckets"]=508,["map"]=96,["registry"]=15811256,["rows"]=160,["stride"]=80},["global"]=47062064,["map"]=32,["phase"]=80,["refs"]=56,["s"]={["ability"]=4,["backpackFed"]=60}},["wield"]={["global"]=47061216,["map"]=24,["rows"]=56},["world"]=47071672},["weapons"]={["global"]=47061008,["table"]=40}}},["6AE0E5FF:03382000:6AE0964A"]={["build"]="26251122",["events"]={["corpses"]={["count"]=24,["descriptors"]=64,["global"]=47061720,["origin"]=60,["records"]=72,["stride"]=72},["destruction"]={["count"]=12,["descriptors"]=16432,["flags"]=8,["global"]=47060736,["holes"]={["095686275A113614"]="shrieker",["0DF874E208040D2F"]="base",["36CC8EAD2BB18D78"]="hiveguard",["3A2CEF12ED32A088"]="bile_titan",["4776A1CF3F19A13B"]="stalker",["7E4C6B45BCC45C3F"]="warrior_captive",["8901F188DB366B4B"]="scavenger",["8C31B749759CBD61"]="warrior",["97DD3178E9F0AB70"]="prowler",["9B58C95349D051F9"]="spitter",["9D8632A79C2D9789"]="warrior_tutorial",["B6A181ADCF547AEB"]="warrior_ceiling",["BC2AF8548C6D5E06"]="hunter",["D666AA61D804D311"]="scavenger_captive",["F78BF0FF5C62140D"]="boomer"},["levelUnit"]={["method"]=2730000,["methodBytes"]="488d4148c3",["sceneGraphOffset"]=72,["vtable"]=24202960},["maxInstances"]=1024,["records"]=810872,["stage"]=7,["stride"]=12,["unit"]=0,["world"]=48400248,["worldIndex"]=24624},["engine"]={["entities"]=29076544,["indexMask"]=4194303,["poses"]=40,["sceneGraphMethod"]=2675472,["sceneGraphMethodBytes"]="488d4160c3",["sceneGraphOffset"]=96,["sceneGraphSlot"]=232,["translation"]=48,["unitCount"]=152,["unitGenerations"]=160,["unitId"]=8,["unitObjects"]=136,["unitVtable"]=24202096,["units"]=28014328},["entities"]={["descriptorEntity"]=8,["descriptorStride"]=24,["descriptors"]=15944160,["global"]=47071672,["map"]=15845752,["none"]=48495260},["explosion"]={["capacity"]=256,["count"]=32,["entry"]=40,["entryCreditor"]=24,["entryOwner"]=20,["entrySource"]=16,["entryType"]=12,["kicked"]=36,["perFrame"]=8,["queue"]=48400296,["settingsTable"]=51938432,["stride"]=152,["typeBound"]=425},["health"]={["buckets"]=4144,["capacity"]=4112,["descriptor"]={["entity"]=8,["flags"]=20,["goid"]=16,["size"]=24,["type"]=0,["unit"]=12},["descriptors"]=4168,["extArray"]=4192,["extFields"]={["maxHealth"]=20},["extStride"]=28,["global"]=47061048,["hashCapacity"]=4152,["hashEmpty"]=4156,["hashMultiplier"]=4160,["header"]=4112,["headerSize"]=88,["live"]=4128,["record"]={["downCreditor"]=80,["downDealer"]=72,["downOwner"]=68,["health"]=20,["lastCreditor"]=56,["lastOwner"]=48,["life"]=412,["sinceDamage"]=420},["records"]=4184,["stride"]=440},["playerAvatars"]={["avatarId"]=936,["avatarIdStride"]=32,["entities"]=47071672,["entityBase"]=15944168,["entityStride"]=24,["lifecycle"]=736,["lifecycleNames"]={["2"]="waiting_for_respawn",["3"]="spawned"},["lifecycleStride"]=56,["mapCapacity"]=15878552,["mapEmpty"]=15878556,["mapMultiplier"]=15878560,["mapSlots"]=15878544,["noNetworkId"]=32767},["players"]={["count"]=132,["descriptorEntity"]=8,["descriptors"]=232,["global"]=47060504,["localPeer"]=45976,["localUser"]=48464424,["maxPlayers"]=4,["peerStride"]=56,["peers"]=712},["state"]={["descriptorEntity"]=8,["descriptorFlags"]=20,["game"]=47060232,["gameMode"]=47061072,["gameModeCount"]=8,["gameModeDescriptor"]=56,["gameModeType"]=64,["mission"]=4,["modeNames"]={"None","Mission","Horde","Opportunity","Tutorial","Blitz","Gloom","Infiltration"},["names"]={"None","Splash","TitleScreen","Ship","Mission","PrepareShip","PrepareMission","PrepareTestLevel","PrepareDebugMission"},["state"]=705180},["stats"]={["entryStride"]=20,["entryValue"]=4,["indexCapacity"]=228704,["indexEmpty"]=228708,["indexMultiplier"]=228712,["indexSlots"]=228696,["keys"]={["dealt_damage"]=1551509808,["dealt_kills"]=3566519756,["projectiles_fired"]=1448579290,["projectiles_hit"]=2306495825,["received_deaths"]=2641135157},["maxPlayers"]=4,["recordBase"]=228760,["recordStride"]=40,["score"]=47062176,["sourceBlocks"]=64,["sourceEntries"]=8,["sourceEntryCount"]=16,["sourceStride"]=328,["sources"]=24,["tableCapacity"]=8,["tableEmpty"]=12,["tableEntries"]=0,["tableMultiplier"]=16},["wielder"]={["slotCount"]=5,["slotStride"]=80,["slots"]=96,["stride"]=464,["wielder"]=47062992,["wielderHash"]=48}},["identity"]={["exe"]={["size"]=44032000,["stamp"]=1793103434},["game"]={["size"]=54009856,["stamp"]=1793123839}},["player"]={["aim"]={["aimingBit"]=18,["blockBit"]=44,["camera"]=48400336,["cameraAim"]=5535912,["cameraAimStride"]=120,["cameraForward"]=28,["cameraPos"]=60,["depth"]=236,["flags"]=5499024,["frozen"]=5494962,["impact"]=12,["screen"]=228,["target"]=0,["weaponData"]=47062688,["weaponDataMap"]=48,["weaponDataRows"]=88,["weaponDataStride"]=1008},["backpacks"]={["attach"]={["global"]=47061064,["map"]=24,["parent"]=0,["rows"]=56,["stride"]=172},["controller"]={["active"]=0,["global"]=47061440,["map"]=24,["rows"]=64,["shield"]=4,["stride"]=8},["deposit"]={["drone"]=4},["displacement"]={["cfg"]={["base"]=32,["buckets"]=2,["map"]=96,["registry"]=15812560,["rows"]=160,["stride"]=632},["global"]=47062152,["heat"]=80,["map"]=32,["s"]={["cool"]=152,["perWarp"]=148,["warn"]=144}},["explosive"]={["f"]={["armed"]=24,["detonated"]=1,["fuse"]=28,["started"]=32},["global"]=47061208,["l"]={["remaining"]=8,["running"]=1},["local"]=96,["localStride"]=64,["map"]=56,["sync"]=104,["syncStride"]=64},["jumppack"]={["active"]=0,["cfg"]={["base"]=96,["buckets"]=6,["map"]=96,["registry"]=15812480,["rows"]=160,["stride"]=280},["global"]=47062392,["map"]=32,["s"]={["hover"]=153},["state"]=80,["stateStride"]=5,["thrust"]=4},["mount"]={["count"]=0,["global"]=47060456,["ids"]=4,["map"]=32,["max"]=5,["sync"]=80,["syncStride"]=24},["recharge"]={["cfg"]={["base"]=96,["buckets"]=6,["map"]=88,["registry"]=15811136,["rows"]=152,["stride"]=4},["global"]=47061272,["map"]=32,["s"]={["max"]=0},["value"]=72},["shield"]={["cfg"]={["base"]=480,["buckets"]=30,["map"]=104,["registry"]=15811096,["rows"]=168,["stride"]=344},["f"]={["broken"]=2,["enabled"]=0,["recharging"]=3,["up"]=1,["value"]=4},["global"]=47060952,["l"]={["delay"]=76},["local"]=80,["localStride"]=136,["map"]=48,["s"]={["delayBreak"]=92,["delayHit"]=88,["max"]=76,["rate"]=96},["sync"]=88,["syncStride"]=20}},["balls"]={["activated"]=44,["beacon"]=28,["capacity"]=40,["descEntity"]=8,["descFlags"]=20,["descNetwork"]=16,["descriptors"]=96,["global"]=47061088,["index"]=12,["live"]=52,["owned"]=56,["rowStride"]=64,["rows"]=120,["target"]=16,["thrower"]=48},["buffs"]={["boosters"]={["count"]=21,["grant"]=4,["hash"]=0,["loc"]=16,["stride"]=56,["table"]=46883392},["history"]={["booster"]=360,["count"]=186368,["global"]=48464264,["inactive"]=40,["peer"]=0,["received"]=44,["stride"]=5824},["status"]={["e"]={["duration"]=16,["elapsed"]=12,["intensity"]=24,["linger"]=8,["slot"]=4,["stacks"]=28,["type"]=0},["entries"]=1328,["entryMax"]=45,["entryStride"]=48,["global"]=47060944,["live"]=4804,["map"]=4816,["maskStride"]=4712,["masks"]=4856,["refs"]=4840,["slots"]=8,["stacks"]=128,["timerCount"]=8,["timerStride"]=3560,["timers"]=4848,["types"]=74},["team"]={["global"]=47061744,["list"]=20,["slots"]=4}},["getters"]={["capacity"]=7662544,["grenades_max"]=10222048,["mags"]=7665376,["mags_max"]=7665968,["rounds"]=7660864,["stims_max"]=10222368},["health"]={["current"]=20,["ext"]=48,["extStride"]=28,["global"]=47061048,["life"]=412,["max"]=20,["recordEntity"]=8,["recordUnit"]=12,["records"]=24,["rows"]=40,["stride"]=440,["table"]=4144},["inventory"]={["category"]=28,["global"]=47061224,["grenades"]=0,["heldSlot"]={["1"]=0,["2"]=4,["3"]=8,["4"]=16,["5"]=16,["6"]=12},["override"]={["category"]=5496020,["descriptors"]=272,["flag"]=20,["global"]=47062752,["map"]=248,["stride"]=4672},["rowStride"]=48,["rows"]=80,["slotNames"]={["0"]="primary",["12"]="slot_0C",["16"]="held_item",["4"]="secondary",["8"]="support"},["stims"]=4,["sync"]=88,["syncStride"]=8,["table"]=40},["lobby"]={["browser"]=127024,["hostPeer"]=45992,["lm"]={["active"]=7078,["count"]=7088,["handle"]=0,["memberMax"]=4,["members"]=7000,["propCount"]=27,["propStride"]=257,["props"]=56,["ready"]=3,["state"]=7084},["localPeer"]=45976,["manager"]=119928,["mode"]={["a"]=47060216,["aOff"]=40,["b"]=47063064,["bOff"]=9},["players"]=91024,["search"]={["array"]=160,["cap"]=156,["count"]=152,["keyLen"]=13,["keys"]=28,["max"]=50,["owner"]=0,["propCount"]=24,["propMax"]=30,["refreshing"]=176,["size"]=2344,["valueLen"]=64,["values"]=418},["session"]=48464424},["names"]={["count"]=8,["global"]=48464400,["name"]=8,["nameMax"]=129,["peer"]=0,["stride"]=192},["pool"]={["combo"]={["base"]=224,["slotCount"]=4,["slotN"]=8,["slotStride"]=12,["slotsEnd"]=96,["stride"]=280,["techMax"]=240,["techMin"]=236,["techWeightStride"]=8,["techWeights"]=160},["diff"]={["fallback"]={["bots"]=600,["default"]=564,["illuminate"]=636,["x"]=32},["picks"]=272,["pool"]={["bots"]=372,["default"]=276,["illuminate"]=468,["onlyIfEmpty"]=8,["stride"]=12,["weight"]=4},["stride"]=816,["table"]=46416512,["tech"]=236},["effdef"]={["category"]=4,["coef"]=44,["count"]=53248,["global"]=48464080,["key2"]=8,["stride"]=52,["subtype"]=36,["subtypeGroup"]=2,["type"]=24,["typeTag"]=13,["value"]=28},["effq"]={["catCombos"]=72,["catTags"]=40,["max"]=128},["entry"]={["difficulty"]=60,["difficultyKey"]=60,["flag40"]=64,["missionId"]=44,["opIndex"]=40,["seed"]=52,["template"]=48},["flags"]={["gateA"]=4365,["gateB"]=4377,["global"]=47060232},["glist"]={["count"]=11392,["entriesFixed"]=32,["entryStride"]=356,["global"]=48464504,["itemCount"]=80,["itemStride"]=16,["itemTypeCoef"]=15,["itemTypeTag"]=17,["itemValue"]=4,["maxValues"]=32,["required"]=92,["scope"]=84,["target"]=88},["gmod"]={["idCount"]=2348,["ids"]=2336,["planetCount"]=2480,["planets"]=2352},["hash"]={["cullSeed0"]=3781555287,["cullSeed1"]=3964548889,["maxDiffSeed0"]=2938211500,["maxDiffSeed1"]=4205559465,["mul"]=1540483477,["shift"]=24},["m"]={["difficulty"]=17,["race"]=16,["seed"]=8},["map"]={["dst"]=16,["prio"]=40,["rounds"]=5,["src"]=8,["stride"]=48,["tag"]=0,["techMax"]=36,["techMin"]=32},["maxDiff"]={["default"]=10},["obj"]={["count"]=153,["entitiesN"]=8,["entitiesOfFirst"]=46825352,["stride"]=160,["table"]=46825264},["op"]={["missionCount"]=84,["missionIdx"]=85,["planet"]=16,["region"]=24,["status"]=72,["type"]=28,["typeMax"]=14,["valid"]=52},["planner"]={["set"]=102044,["tech"]=102028},["regionObj"]={["count"]=96,["list"]=88},["regionType"]={["table"]=46800704},["roster"]={["bots"]=33474304,["bugs"]=33474480,["combos0"]=32,["combos0N"]=40,["combos7"]=144,["combos7N"]=152,["illuminate"]=33485696,["map"]=16,["mapN"]=24,["neutral"]=33473264,["neutralCount"]=27,["neutralRows"]=46715504,["rowCount"]=8,["rowStride"]=128},["row"]={["entity"]=8,["forced"]=120,["tagsAny"]=88,["tagsExclRel"]=16,["weights"]=48},["session"]={["gate"]=92142,["global"]=48464424},["set"]={["cap"]=16,["count"]=64},["settings"]={["cap"]=8,["empty"]=12,["entryStrideA"]=3,["entryStrideB"]=16,["global"]=48464168,["mult"]=16,["result"]=8,["retType"]=12,["retValue"]=16,["tableA"]=73848,["tableB"]=49232,["typeInt"]=6},["state"]={["template"]=58},["tmpl"]={["category"]=52,["categorySpecial"]=2,["exclude"]=20,["excludeN"]=8,["missionCategory"]=52,["objN"]=32,["objStride"]=24,["objectives"]=51571600,["race"]=8,["specialKey"]=864,["specialTag"]=1101324148,["stride"]=896,["table"]=51571536},["typeMod"]={["stride"]=80,["table"]=33341328},["vocab"]={["count"]=35,["table"]=33987952},["w2"]={["events"]={["count"]=494868,["idCount"]=494732,["ids"]=494700,["planet"]=494696,["stride"]=44},["gmods"]={["base"]=470104,["count"]=490072,["stride"]=2496},["planetFx"]={["count"]=287080,["ids"]=286952},["planetFxStride"]=304,["planetRow"]={["effCount"]=200,["effIds"]=184},["planetRowStride"]=280,["region"]={["key"]=8},["regionCount"]=155672,["regionStride"]=24,["regions"]=143384},["war"]={["curOpRow"]=1548960,["curPlanet"]=1548952,["curPlanetW2"]=495200,["entries"]=1022480,["entryCount"]=1047560,["entryStride"]=76,["global"]=48464416,["opMax"]=110,["opRows"]=1012352,["opStride"]=92,["planetCount"]=1197132,["planetDisabled"]=1053956,["planetOwnerA"]=1340540,["planetOwnerB"]=1340568,["planetStride2"]=304,["regionKeyCount"]=2066712,["regionKeys"]=2066704,["regionObjs"]=2066696,["w2"]=1053752}},["squadAmmo"]={["heat"]={["sinksMax"]=92},["inventory"]={["grenades"]=0,["stims"]=4,["stock"]=88,["stockStride"]=8},["magazine"]={["cfg"]={["base"]=8832,["buckets"]=552,["map"]=96,["registry"]=15810384,["rows"]=160,["stride"]=160},["f"]={["chamber"]=8,["mags"]=0,["rounds"]=4},["global"]=47060984,["map"]=32,["s"]={["capacity"]=136,["chambered"]=156,["magsMax"]=148},["sync"]=80,["syncStride"]=12},["modifier"]={["count"]=0,["global"]=47062144,["ids"]=4,["magStat"]=12,["map"]=24,["rows"]=64,["stride"]=56,["values"]=32},["rounds"]={["cfg"]={["base"]=800,["buckets"]=50,["map"]=104,["registry"]=15811296,["rows"]=168,["stride"]=136},["f"]={["ammoType"]=4,["chamber"]=16,["mags"]=0,["roundsA"]=8,["roundsB"]=12},["global"]=47062704,["map"]=40,["s"]={["capA"]=72,["capA2"]=96,["capB"]=76,["capB2"]=100,["chambered"]=104,["magsMax"]=80,["magsStep"]=92,["typeA"]=64,["typeB"]=68},["sync"]=88,["syncStride"]=20},["weapons"]={["flagStride"]=40,["flags"]=80,["refs"]=64}},["stratagems"]={["arrival"]=32,["clock"]=47060216,["clockNow"]=24,["cooldownEnd"]=24,["count"]=1984,["descriptor"]={["callIn"]=84,["category"]=60,["codeCount"]=72,["codes"]=64,["cooldown"]=104,["cooldownType"]=148,["flags1"]=128,["id"]=4,["uses"]=80},["descriptorCount"]=154,["descriptors"]=51933408,["entries"]=448,["entryStride"]=48,["granted"]=9,["history"]=48464264,["lastUsed"]=16,["maxEntries"]=16,["maxRecords"]=32,["nameTable"]=33936784,["names"]={["0"]="None",["1"]="DropoffTank",["10"]="DropoffCombatWalker_Autocannon",["100"]="FafMissileLauncherHelghast",["101"]="EmergencyExtractionBeacon",["102"]="Expendable_Machinegun",["103"]="Melee_Sledge_Hammer",["104"]="AmmoBackpack",["105"]="MobileCommsRelay",["106"]="CarpetBomb",["107"]="TurretTesla",["108"]="DropoffFrv",["109"]="OrbitalNapalmBarrage",["11"]="RaiseFlag",["110"]="OrbitalLaser",["111"]="Scrambler",["112"]="AmmoRack_PresidentReward",["113"]="Minigun",["114"]="ImmediateExtractionBeacon",["115"]="Flamethrower",["116"]="harpoon_gun",["117"]="Melee_Flag",["118"]="Drone_Laser_Rifle",["119"]="DropoffSEAFSquad",["12"]="MineDeployer_AntiTank",["120"]="TurretMortar",["121"]="OrbitalShell",["122"]="MineDeployer",["123"]="HellbombBackpack",["124"]="TurretMachinegunGPMG",["125"]="SpireSterilizer",["126"]="CallInDestroyer",["127"]="ReinforcementBeacon",["128"]="OrbitalBarrage",["129"]="EagleAirstrikeGas",["13"]="LightMachinegun",["130"]="BeltFedGrenadeLauncher",["131"]="UploadDiscovery",["132"]="DrillingCharge",["133"]="Recoilless",["134"]="GrenadeLauncherTactical",["135"]="Nuke",["136"]="EagleAirstrikeNapalm",["137"]="JumppackBackpack",["138"]="DropoffFrv_Flamer",["139"]="OrbitalStrike",["14"]="C4",["140"]="TurretAutocannon",["141"]="DropoffSpecialCargoContainer",["142"]="MineDeployer_IncendiaryMines",["143"]="EagleRocket",["144"]="Sniper",["145"]="OrbitalConfetti",["146"]="Drone_GASPROJECTOR",["147"]="JumppackBackpack_PresidentReward",["148"]="TurretManned",["149"]="SOSBeacon",["15"]="LATOneshot_Booster",["150"]="EagleMissile",["151"]="LATOneshot",["152"]="Extract",["153"]="LaserPulseCannon",["16"]="ExpendableMassiveRocketLauncher",["17"]="BugThumper",["18"]="EagleAirstrike",["19"]="SeismicProbe",["2"]="Drone_Stun",["20"]="MedicBackpack_PresidentReward",["21"]="OrbitalWalkingBarrage",["22"]="EnergyShield",["23"]="TurretLaserCannon",["24"]="DisplacementBackpack",["25"]="AutomaticCannon",["26"]="DropoffFrv_Supply",["27"]="DropoffCombatWalker",["28"]="SniperRifleDuo",["29"]="SEAF_Gun",["3"]="EagleBomb",["30"]="DarkFluidBackpack",["31"]="EagleCAS",["32"]="MissionHellbombBackpack",["33"]="Heavy_Mg",["34"]="AmmoRack",["35"]="OrbitalStun",["36"]="EagleStrafe",["37"]="OilRigExtract",["38"]="DropoffCombatWalker_PresidentReward",["39"]="EagleAirstrikeSmoke",["4"]="OrbitalGatlingBarrage",["40"]="ExpendableNapalmLauncher",["41"]="Tutorial_Extract",["42"]="OrbitalGas",["43"]="DropoffHellbomb",["44"]="EnergyShieldBackpack",["45"]="TurretMortar_Staticfield",["46"]="PlasmaBlaster",["47"]="MineDeployer_GasMines",["48"]="TankReloadHE",["49"]="DataJack",["5"]="OrbitalIlluminationFlare",["50"]="EagleFlyBy",["51"]="EagleRearm",["52"]="DropoffTankStorm",["53"]="Melee_Chainsaw_Greatsword",["54"]="TurretMortar_Gas",["55"]="TurretRocket",["56"]="Air_Burst_Rocket_Launcher",["57"]="HoverpackBackpack",["58"]="Railgun",["59"]="Drone_FLAMETHROWER",["6"]="LaserGuidedMissileLauncher",["60"]="OrbitalRailcannon",["61"]="Cover_Grenade_Launcher",["62"]="TankReloadCanister",["63"]="Chem_Gun",["64"]="OrbitalWalkingBarrageSmoke",["65"]="LaserCannon",["66"]="LaserRifleIon",["67"]="TCS03Thumper",["68"]="EagleClusterbombs",["69"]="TurretMachinegun",["7"]="ExtractionBeacon",["70"]="DirectionalEnergyShield",["71"]="ArcThrower",["72"]="TurretRocket_PresidentReward",["73"]="ProspectingDrill",["74"]="DropoffCargoContainer",["75"]="DropoffBugPlug",["76"]="DroneMG",["77"]="OrbitalSmoke",["78"]="FafMissileLauncher",["79"]="CyborgCarryData",["8"]="TurretFlamethrower",["80"]="HealthPackRack",["81"]="ShoulderMountedCamera",["82"]="CarryData",["83"]="GrenadeLauncher",["84"]="Energy_Weapon_Shark",["85"]="Machinegun_PresidentReward",["86"]="OrbitalShot",["87"]="JammedPinata",["88"]="RaiseFlag_no_clear_area",["89"]="RemoteExplosives",["9"]="TurretMannedAntiTank",["90"]="heavy_flamethrower",["91"]="DropoffCombatWalker_Breacher",["92"]="MiniMissile",["93"]="HealthPackRack_PresidentReward",["94"]="DropoffCombatWalkerLumberer",["95"]="Machinegun",["96"]="Tutorial_ReinforcementBeacon",["97"]="DropoffPoisonDrill",["98"]="TankReloadAT",["99"]="BallisticShield"},["peer"]=0,["poolCount"]=16,["poolUses"]=292628,["recordCount"]=186368,["recordStride"]=5824,["reinforceActive"]=8,["reinforceCooldown"]=80,["reinforceType"]=127,["type"]=0,["uses"]=4},["strikes"]={["bombardment"]={["active"]=32,["buckets"]=46,["copies"]=176,["f"]={["areaSize"]=36,["bombInterval"]=8,["bombJitter"]=12,["fireHeight"]=44,["initialDelay"]=0,["numBombs"]=4,["numSalvos"]=24,["salvoInterval"]=28,["salvoJitter"]=32,["speed"]=96,["startDelay"]=128,["startHalf"]=40,["types"]=64,["walkAngle"]=132,["wanderMax"]=20,["wanderMin"]=16},["global"]=47062696,["header"]=736,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["heading"]=20,["perSalvo"]=0,["pos"]=8,["salvoCount"]=4,["seed"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["centre"]=20,["fired"]=0,["projCount"]=76,["projIndex"]=72,["rng"]=32,["salvoTimer"]=16,["salvos"]=12,["shells"]=4,["timer"]=8,["velocity"]=40},["rowStride"]=112,["rows"]=88,["slot"]=15811912,["stride"]=192},["descriptor"]={["payloadCount"]=160,["payloads"]=152},["eagle"]={["active"]=32,["buckets"]=22,["copies"]=176,["f"]={["bombInterval"]=56,["fireDuration"]=52,["pattern"]=20,["payload"]=16,["projectile"]=24,["strafeLength"]=124},["global"]=47060992,["header"]=352,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["attack"]=12,["start"]=0,["stratagem"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["aim"]=84,["position"]=120,["progress"]=196,["state"]=8,["stratagem"]=300,["thrower"]=4},["rowStride"]=312,["rows"]=88,["slot"]=15812928,["stride"]=336},["explosion"]={["inner"]=16,["outer"]=20,["stagger"]=24},["orbital"]={["active"]=72,["buckets"]=4,["copies"]=216,["f"]={["duration"]=460,["projectile"]=532,["searchRadius"]=472,["speed"]=468,["zoneShape"]=484,["zoneSize"]=488},["global"]=47061424,["header"]=64,["override"]=152,["overrideCap"]=160,["overrideEmpty"]=164,["overrideMult"]=168,["owned"]=76,["paramStride"]=44,["params"]=136,["records"]=112,["row"]={["beam"]=0,["origin"]=12,["railTimer"]=976,["startDelay"]=112,["stratagem"]=980,["timeLeft"]=108},["rowStride"]=1024,["rows"]=128,["slot"]=15812832,["stride"]=568},["patterns"]={["count"]=8,["max"]=12,["stride"]=100,["table"]=46429760},["projectiles"]={["explosion"]=144,["speed"]=32,["table"]=51916400},["record"]={["entity"]=8,["flags"]=20,["hash"]=0},["root"]=47071672,["stat"]={["area"]=6,["cap"]=32,["defaults"]=33333264,["empty"]=36,["global"]=47062144,["ids"]=4,["mult"]=40,["rowStride"]=56,["rows"]=64,["slots"]=6,["table"]=24,["values"]=32}},["weaponState"]={["ability"]={["f"]={["active"]=16,["elapsed"]=8,["id"]=0,["speed"]=12},["global"]=47060976,["map"]=24,["rows"]=56,["stride"]=224},["backpackSlot"]=12,["charge"]={["global"]=47062504,["map"]=32,["rows"]=64,["stride"]=40},["deposit"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=96,["registry"]=15811776,["rows"]=160,["stride"]=152},["global"]=47060888,["map"]=32,["refs"]=56,["rows"]=80,["s"]={["max"]=0},["stride"]=8},["flags"]={["rows"]=80,["stride"]=40},["heat"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=104,["registry"]=15812496,["rows"]=168,["stride"]=592},["display"]=80,["displayStride"]=72,["f"]={["charge"]=12,["charging"]=16,["heat"]=4,["locked"]=8,["sinks"]=0,["temperature"]=4},["global"]=47062792,["map"]=40,["refs"]=64,["s"]={["base"]=112,["max"]=96,["overheat"]=104,["unlock"]=100,["warn"]=108},["sync"]=88,["syncStride"]=12},["noEntity"]=48496312,["reload"]={["cfg"]={["base"]=8128,["buckets"]=508,["map"]=96,["registry"]=15811256,["rows"]=160,["stride"]=80},["global"]=47062064,["map"]=32,["phase"]=80,["refs"]=56,["s"]={["ability"]=4,["backpackFed"]=60}},["wield"]={["global"]=47061216,["map"]=24,["rows"]=56},["world"]=47071672},["weapons"]={["global"]=47061008,["table"]=40}}},["6AF322C1:03382000:6AF2D5E6"]={["build"]="26568081",["events"]={["corpses"]={["count"]=24,["descriptors"]=64,["global"]=47061720,["origin"]=60,["records"]=72,["stride"]=72},["destruction"]={["count"]=12,["descriptors"]=16432,["flags"]=8,["global"]=47060736,["holes"]={["095686275A113614"]="shrieker",["0DF874E208040D2F"]="base",["36CC8EAD2BB18D78"]="hiveguard",["3A2CEF12ED32A088"]="bile_titan",["4776A1CF3F19A13B"]="stalker",["7E4C6B45BCC45C3F"]="warrior_captive",["8901F188DB366B4B"]="scavenger",["8C31B749759CBD61"]="warrior",["97DD3178E9F0AB70"]="prowler",["9B58C95349D051F9"]="spitter",["9D8632A79C2D9789"]="warrior_tutorial",["B6A181ADCF547AEB"]="warrior_ceiling",["BC2AF8548C6D5E06"]="hunter",["D666AA61D804D311"]="scavenger_captive",["F78BF0FF5C62140D"]="boomer"},["levelUnit"]={["method"]=2730176,["methodBytes"]="488d4148c3",["sceneGraphOffset"]=72,["vtable"]=24202928},["maxInstances"]=1024,["records"]=810872,["stage"]=7,["stride"]=12,["unit"]=0,["world"]=48400248,["worldIndex"]=24624},["engine"]={["entities"]=29076544,["indexMask"]=4194303,["poses"]=40,["sceneGraphMethod"]=2675648,["sceneGraphMethodBytes"]="488d4160c3",["sceneGraphOffset"]=96,["sceneGraphSlot"]=232,["translation"]=48,["unitCount"]=152,["unitGenerations"]=160,["unitId"]=8,["unitObjects"]=136,["unitVtable"]=24202064,["units"]=28014328},["entities"]={["descriptorEntity"]=8,["descriptorStride"]=24,["descriptors"]=15944160,["global"]=47071672,["map"]=15845752,["none"]=48495260},["explosion"]={["capacity"]=256,["count"]=32,["entry"]=40,["entryCreditor"]=24,["entryOwner"]=20,["entrySource"]=16,["entryType"]=12,["kicked"]=36,["perFrame"]=8,["queue"]=48400296,["settingsTable"]=51938432,["stride"]=152,["typeBound"]=425},["health"]={["buckets"]=4144,["capacity"]=4112,["descriptor"]={["entity"]=8,["flags"]=20,["goid"]=16,["size"]=24,["type"]=0,["unit"]=12},["descriptors"]=4168,["extArray"]=4192,["extFields"]={["maxHealth"]=20},["extStride"]=28,["global"]=47061048,["hashCapacity"]=4152,["hashEmpty"]=4156,["hashMultiplier"]=4160,["header"]=4112,["headerSize"]=88,["live"]=4128,["record"]={["downCreditor"]=80,["downDealer"]=72,["downOwner"]=68,["health"]=20,["lastCreditor"]=56,["lastOwner"]=48,["life"]=412,["sinceDamage"]=420},["records"]=4184,["settings"]={["base"]=16192,["buckets"]=1012,["overrideArray"]=4272,["overrideMap"]=4208,["registry"]=15812160,["stride"]=22096,["zoneConstitution"]=756,["zoneMax"]=752,["zoneName"]=616,["zoneStride"]=552},["stride"]=440,["zones"]={["array"]=248,["count"]=38}},["playerAvatars"]={["avatarId"]=936,["avatarIdStride"]=32,["entities"]=47071672,["entityBase"]=15944168,["entityStride"]=24,["lifecycle"]=736,["lifecycleNames"]={["2"]="waiting_for_respawn",["3"]="spawned"},["lifecycleStride"]=56,["mapCapacity"]=15878552,["mapEmpty"]=15878556,["mapMultiplier"]=15878560,["mapSlots"]=15878544,["noNetworkId"]=32767},["players"]={["count"]=132,["descriptorEntity"]=8,["descriptors"]=232,["global"]=47060504,["localPeer"]=45976,["localUser"]=48464424,["maxPlayers"]=4,["peerStride"]=56,["peers"]=712},["state"]={["descriptorEntity"]=8,["descriptorFlags"]=20,["game"]=47060232,["gameMode"]=47061072,["gameModeCount"]=8,["gameModeDescriptor"]=56,["gameModeType"]=64,["mission"]=4,["modeNames"]={"None","Mission","Horde","Opportunity","Tutorial","Blitz","Gloom","Infiltration"},["names"]={"None","Splash","TitleScreen","Ship","Mission","PrepareShip","PrepareMission","PrepareTestLevel","PrepareDebugMission"},["state"]=705180},["stats"]={["entryStride"]=20,["entryValue"]=4,["indexCapacity"]=228704,["indexEmpty"]=228708,["indexMultiplier"]=228712,["indexSlots"]=228696,["keys"]={["dealt_damage"]=1551509808,["dealt_kills"]=3566519756,["projectiles_fired"]=1448579290,["projectiles_hit"]=2306495825,["received_deaths"]=2641135157},["maxPlayers"]=4,["recordBase"]=228760,["recordStride"]=40,["score"]=47062176,["sourceBlocks"]=64,["sourceEntries"]=8,["sourceEntryCount"]=16,["sourceStride"]=328,["sources"]=24,["tableCapacity"]=8,["tableEmpty"]=12,["tableEntries"]=0,["tableMultiplier"]=16},["wielder"]={["slotCount"]=5,["slotStride"]=80,["slots"]=96,["stride"]=464,["wielder"]=47062992,["wielderHash"]=48}},["identity"]={["exe"]={["size"]=44032000,["stamp"]=1794299366},["game"]={["size"]=54009856,["stamp"]=1794319041}},["player"]={["aim"]={["aimingBit"]=18,["blockBit"]=44,["camera"]=48400336,["cameraAim"]=5535912,["cameraAimStride"]=120,["cameraForward"]=28,["cameraPos"]=60,["depth"]=236,["flags"]=5499024,["frozen"]=5494962,["impact"]=12,["screen"]=228,["target"]=0,["weaponData"]=47062688,["weaponDataMap"]=48,["weaponDataRows"]=88,["weaponDataStride"]=1008},["backpacks"]={["attach"]={["global"]=47061064,["map"]=24,["parent"]=0,["rows"]=56,["stride"]=172},["controller"]={["active"]=0,["global"]=47061440,["map"]=24,["rows"]=64,["shield"]=4,["stride"]=8},["deposit"]={["drone"]=4},["displacement"]={["cfg"]={["base"]=32,["buckets"]=2,["map"]=96,["registry"]=15812560,["rows"]=160,["stride"]=632},["global"]=47062152,["heat"]=80,["map"]=32,["s"]={["cool"]=152,["perWarp"]=148,["warn"]=144}},["explosive"]={["f"]={["armed"]=24,["detonated"]=1,["fuse"]=28,["started"]=32},["global"]=47061208,["l"]={["remaining"]=8,["running"]=1},["local"]=96,["localStride"]=64,["map"]=56,["sync"]=104,["syncStride"]=64},["jumppack"]={["active"]=0,["cfg"]={["base"]=96,["buckets"]=6,["map"]=96,["registry"]=15812480,["rows"]=160,["stride"]=280},["global"]=47062392,["map"]=32,["s"]={["hover"]=153},["state"]=80,["stateStride"]=5,["thrust"]=4},["mount"]={["count"]=0,["global"]=47060456,["ids"]=4,["map"]=32,["max"]=5,["sync"]=80,["syncStride"]=24},["recharge"]={["cfg"]={["base"]=96,["buckets"]=6,["map"]=88,["registry"]=15811136,["rows"]=152,["stride"]=4},["global"]=47061272,["map"]=32,["s"]={["max"]=0},["value"]=72},["shield"]={["cfg"]={["base"]=480,["buckets"]=30,["map"]=104,["registry"]=15811096,["rows"]=168,["stride"]=344},["f"]={["broken"]=2,["enabled"]=0,["recharging"]=3,["up"]=1,["value"]=4},["global"]=47060952,["l"]={["delay"]=76},["local"]=80,["localStride"]=136,["map"]=48,["s"]={["delayBreak"]=92,["delayHit"]=88,["max"]=76,["rate"]=96},["sync"]=88,["syncStride"]=20}},["balls"]={["activated"]=44,["beacon"]=28,["capacity"]=40,["descEntity"]=8,["descFlags"]=20,["descNetwork"]=16,["descriptors"]=96,["global"]=47061088,["index"]=12,["live"]=52,["owned"]=56,["rowStride"]=64,["rows"]=120,["target"]=16,["thrower"]=48},["buffs"]={["boosters"]={["count"]=21,["grant"]=4,["hash"]=0,["loc"]=16,["stride"]=56,["table"]=46883392},["history"]={["booster"]=360,["count"]=186368,["global"]=48464264,["inactive"]=40,["peer"]=0,["received"]=44,["stride"]=5824},["status"]={["e"]={["duration"]=16,["elapsed"]=12,["intensity"]=24,["linger"]=8,["slot"]=4,["stacks"]=28,["type"]=0},["entries"]=1328,["entryMax"]=45,["entryStride"]=48,["global"]=47060944,["live"]=4804,["map"]=4816,["maskStride"]=4712,["masks"]=4856,["refs"]=4840,["slots"]=8,["stacks"]=128,["timerCount"]=8,["timerStride"]=3560,["timers"]=4848,["types"]=74},["team"]={["global"]=47061744,["list"]=20,["slots"]=4}},["getters"]={["capacity"]=7662544,["grenades_max"]=10222096,["mags"]=7665376,["mags_max"]=7665968,["rounds"]=7660864,["stims_max"]=10222416},["health"]={["current"]=20,["ext"]=48,["extStride"]=28,["global"]=47061048,["life"]=412,["max"]=20,["recordEntity"]=8,["recordUnit"]=12,["records"]=24,["rows"]=40,["stride"]=440,["table"]=4144},["inventory"]={["category"]=28,["global"]=47061224,["grenades"]=0,["heldSlot"]={["1"]=0,["2"]=4,["3"]=8,["4"]=16,["5"]=16,["6"]=12},["override"]={["category"]=5496020,["descriptors"]=272,["flag"]=20,["global"]=47062752,["map"]=248,["stride"]=4672},["rowStride"]=48,["rows"]=80,["slotNames"]={["0"]="primary",["12"]="slot_0C",["16"]="held_item",["4"]="secondary",["8"]="support"},["stims"]=4,["sync"]=88,["syncStride"]=8,["table"]=40},["lobby"]={["browser"]=127024,["hostPeer"]=45992,["lm"]={["active"]=7078,["count"]=7088,["handle"]=0,["memberMax"]=4,["members"]=7000,["propCount"]=27,["propStride"]=257,["props"]=56,["ready"]=3,["state"]=7084},["localPeer"]=45976,["manager"]=119928,["mode"]={["a"]=47060216,["aOff"]=40,["b"]=47063064,["bOff"]=9},["players"]=91024,["search"]={["array"]=160,["cap"]=156,["count"]=152,["keyLen"]=13,["keys"]=28,["max"]=50,["owner"]=0,["propCount"]=24,["propMax"]=30,["refreshing"]=176,["size"]=2344,["valueLen"]=64,["values"]=418},["session"]=48464424},["marks"]={["descriptors"]=56,["flag"]=16,["global"]=47060480,["map"]=32,["rows"]=64,["stride"]=24,["time"]=8},["names"]={["count"]=8,["global"]=48464400,["name"]=8,["nameMax"]=129,["peer"]=0,["stride"]=192},["pool"]={["combo"]={["base"]=224,["slotCount"]=4,["slotN"]=8,["slotStride"]=12,["slotsEnd"]=96,["stride"]=280,["techMax"]=240,["techMin"]=236,["techWeightStride"]=8,["techWeights"]=160},["diff"]={["fallback"]={["bots"]=600,["default"]=564,["illuminate"]=636,["x"]=32},["picks"]=272,["pool"]={["bots"]=372,["default"]=276,["illuminate"]=468,["onlyIfEmpty"]=8,["stride"]=12,["weight"]=4},["stride"]=816,["table"]=46416512,["tech"]=236},["effdef"]={["category"]=4,["coef"]=44,["count"]=53248,["global"]=48464080,["key2"]=8,["stride"]=52,["subtype"]=36,["subtypeGroup"]=2,["type"]=24,["typeTag"]=13,["value"]=28},["effq"]={["catCombos"]=72,["catTags"]=40,["max"]=128},["entry"]={["difficulty"]=60,["difficultyKey"]=60,["flag40"]=64,["missionId"]=44,["opIndex"]=40,["seed"]=52,["template"]=48},["flags"]={["gateA"]=4365,["gateB"]=4377,["global"]=47060232},["glist"]={["count"]=11392,["entriesFixed"]=32,["entryStride"]=356,["global"]=48464504,["itemCount"]=80,["itemStride"]=16,["itemTypeCoef"]=15,["itemTypeTag"]=17,["itemValue"]=4,["maxValues"]=32,["required"]=92,["scope"]=84,["target"]=88},["gmod"]={["idCount"]=2348,["ids"]=2336,["planetCount"]=2480,["planets"]=2352},["hash"]={["cullSeed0"]=3781555287,["cullSeed1"]=3964548889,["maxDiffSeed0"]=2938211500,["maxDiffSeed1"]=4205559465,["mul"]=1540483477,["shift"]=24},["m"]={["difficulty"]=17,["race"]=16,["seed"]=8},["map"]={["dst"]=16,["prio"]=40,["rounds"]=5,["src"]=8,["stride"]=48,["tag"]=0,["techMax"]=36,["techMin"]=32},["maxDiff"]={["default"]=10},["obj"]={["count"]=153,["entitiesN"]=8,["entitiesOfFirst"]=46825352,["stride"]=160,["table"]=46825264},["op"]={["missionCount"]=84,["missionIdx"]=85,["planet"]=16,["region"]=24,["status"]=72,["type"]=28,["typeMax"]=14,["valid"]=52},["planner"]={["set"]=102044,["tech"]=102028},["regionObj"]={["count"]=96,["list"]=88},["regionType"]={["table"]=46800704},["roster"]={["bots"]=33474304,["bugs"]=33474480,["combos0"]=32,["combos0N"]=40,["combos7"]=144,["combos7N"]=152,["illuminate"]=33485696,["map"]=16,["mapN"]=24,["neutral"]=33473264,["neutralCount"]=27,["neutralRows"]=46715504,["rowCount"]=8,["rowStride"]=128},["row"]={["entity"]=8,["forced"]=120,["tagsAny"]=88,["tagsExclRel"]=16,["weights"]=48},["session"]={["gate"]=92142,["global"]=48464424},["set"]={["cap"]=16,["count"]=64},["settings"]={["cap"]=8,["empty"]=12,["entryStrideA"]=3,["entryStrideB"]=16,["global"]=48464168,["mult"]=16,["result"]=8,["retType"]=12,["retValue"]=16,["tableA"]=73848,["tableB"]=49232,["typeInt"]=6},["state"]={["template"]=58},["tmpl"]={["category"]=52,["categorySpecial"]=2,["exclude"]=20,["excludeN"]=8,["missionCategory"]=52,["objN"]=32,["objStride"]=24,["objectives"]=51571600,["race"]=8,["specialKey"]=864,["specialTag"]=1101324148,["stride"]=896,["table"]=51571536},["typeMod"]={["stride"]=80,["table"]=33341328},["vocab"]={["count"]=35,["table"]=33987952},["w2"]={["events"]={["count"]=494868,["idCount"]=494732,["ids"]=494700,["planet"]=494696,["stride"]=44},["gmods"]={["base"]=470104,["count"]=490072,["stride"]=2496},["planetFx"]={["count"]=287080,["ids"]=286952},["planetFxStride"]=304,["planetRow"]={["effCount"]=200,["effIds"]=184},["planetRowStride"]=280,["region"]={["key"]=8},["regionCount"]=155672,["regionStride"]=24,["regions"]=143384},["war"]={["curOpRow"]=1548960,["curPlanet"]=1548952,["curPlanetW2"]=495200,["entries"]=1022480,["entryCount"]=1047560,["entryStride"]=76,["global"]=48464416,["opMax"]=110,["opRows"]=1012352,["opStride"]=92,["planetCount"]=1197132,["planetDisabled"]=1053956,["planetOwnerA"]=1340540,["planetOwnerB"]=1340568,["planetStride2"]=304,["regionKeyCount"]=2066712,["regionKeys"]=2066704,["regionObjs"]=2066696,["w2"]=1053752}},["squadAmmo"]={["heat"]={["sinksMax"]=92},["inventory"]={["grenades"]=0,["stims"]=4,["stock"]=88,["stockStride"]=8},["magazine"]={["cfg"]={["base"]=8832,["buckets"]=552,["map"]=96,["registry"]=15810384,["rows"]=160,["stride"]=160},["f"]={["chamber"]=8,["mags"]=0,["rounds"]=4},["global"]=47060984,["map"]=32,["s"]={["capacity"]=136,["chambered"]=156,["magsMax"]=148},["sync"]=80,["syncStride"]=12},["modifier"]={["count"]=0,["global"]=47062144,["ids"]=4,["magStat"]=12,["map"]=24,["rows"]=64,["stride"]=56,["values"]=32},["rounds"]={["cfg"]={["base"]=800,["buckets"]=50,["map"]=104,["registry"]=15811296,["rows"]=168,["stride"]=136},["f"]={["ammoType"]=4,["chamber"]=16,["mags"]=0,["roundsA"]=8,["roundsB"]=12},["global"]=47062704,["map"]=40,["s"]={["capA"]=72,["capA2"]=96,["capB"]=76,["capB2"]=100,["chambered"]=104,["magsMax"]=80,["magsStep"]=92,["typeA"]=64,["typeB"]=68},["sync"]=88,["syncStride"]=20},["weapons"]={["flagStride"]=40,["flags"]=80,["refs"]=64}},["stratagems"]={["arrival"]=32,["clock"]=47060216,["clockNow"]=24,["cooldownEnd"]=24,["count"]=1984,["descriptor"]={["callIn"]=84,["category"]=60,["codeCount"]=72,["codes"]=64,["cooldown"]=104,["cooldownType"]=148,["flags1"]=128,["id"]=4,["uses"]=80},["descriptorCount"]=154,["descriptors"]=51933408,["entries"]=448,["entryStride"]=48,["granted"]=9,["history"]=48464264,["lastUsed"]=16,["maxEntries"]=16,["maxRecords"]=32,["nameTable"]=33937632,["names"]={["0"]="None",["1"]="DropoffTank",["10"]="DropoffCombatWalker_Autocannon",["100"]="FafMissileLauncherHelghast",["101"]="EmergencyExtractionBeacon",["102"]="Expendable_Machinegun",["103"]="Melee_Sledge_Hammer",["104"]="AmmoBackpack",["105"]="MobileCommsRelay",["106"]="CarpetBomb",["107"]="TurretTesla",["108"]="DropoffFrv",["109"]="OrbitalNapalmBarrage",["11"]="RaiseFlag",["110"]="OrbitalLaser",["111"]="Scrambler",["112"]="AmmoRack_PresidentReward",["113"]="Minigun",["114"]="ImmediateExtractionBeacon",["115"]="Flamethrower",["116"]="harpoon_gun",["117"]="Melee_Flag",["118"]="Drone_Laser_Rifle",["119"]="DropoffSEAFSquad",["12"]="MineDeployer_AntiTank",["120"]="TurretMortar",["121"]="OrbitalShell",["122"]="MineDeployer",["123"]="HellbombBackpack",["124"]="TurretMachinegunGPMG",["125"]="SpireSterilizer",["126"]="CallInDestroyer",["127"]="ReinforcementBeacon",["128"]="OrbitalBarrage",["129"]="EagleAirstrikeGas",["13"]="LightMachinegun",["130"]="BeltFedGrenadeLauncher",["131"]="UploadDiscovery",["132"]="DrillingCharge",["133"]="Recoilless",["134"]="GrenadeLauncherTactical",["135"]="Nuke",["136"]="EagleAirstrikeNapalm",["137"]="JumppackBackpack",["138"]="DropoffFrv_Flamer",["139"]="OrbitalStrike",["14"]="C4",["140"]="TurretAutocannon",["141"]="DropoffSpecialCargoContainer",["142"]="MineDeployer_IncendiaryMines",["143"]="EagleRocket",["144"]="Sniper",["145"]="OrbitalConfetti",["146"]="Drone_GASPROJECTOR",["147"]="JumppackBackpack_PresidentReward",["148"]="TurretManned",["149"]="SOSBeacon",["15"]="LATOneshot_Booster",["150"]="EagleMissile",["151"]="LATOneshot",["152"]="Extract",["153"]="LaserPulseCannon",["16"]="ExpendableMassiveRocketLauncher",["17"]="BugThumper",["18"]="EagleAirstrike",["19"]="SeismicProbe",["2"]="Drone_Stun",["20"]="MedicBackpack_PresidentReward",["21"]="OrbitalWalkingBarrage",["22"]="EnergyShield",["23"]="TurretLaserCannon",["24"]="DisplacementBackpack",["25"]="AutomaticCannon",["26"]="DropoffFrv_Supply",["27"]="DropoffCombatWalker",["28"]="SniperRifleDuo",["29"]="SEAF_Gun",["3"]="EagleBomb",["30"]="DarkFluidBackpack",["31"]="EagleCAS",["32"]="MissionHellbombBackpack",["33"]="Heavy_Mg",["34"]="AmmoRack",["35"]="OrbitalStun",["36"]="EagleStrafe",["37"]="OilRigExtract",["38"]="DropoffCombatWalker_PresidentReward",["39"]="EagleAirstrikeSmoke",["4"]="OrbitalGatlingBarrage",["40"]="ExpendableNapalmLauncher",["41"]="Tutorial_Extract",["42"]="OrbitalGas",["43"]="DropoffHellbomb",["44"]="EnergyShieldBackpack",["45"]="TurretMortar_Staticfield",["46"]="PlasmaBlaster",["47"]="MineDeployer_GasMines",["48"]="TankReloadHE",["49"]="DataJack",["5"]="OrbitalIlluminationFlare",["50"]="EagleFlyBy",["51"]="EagleRearm",["52"]="DropoffTankStorm",["53"]="Melee_Chainsaw_Greatsword",["54"]="TurretMortar_Gas",["55"]="TurretRocket",["56"]="Air_Burst_Rocket_Launcher",["57"]="HoverpackBackpack",["58"]="Railgun",["59"]="Drone_FLAMETHROWER",["6"]="LaserGuidedMissileLauncher",["60"]="OrbitalRailcannon",["61"]="Cover_Grenade_Launcher",["62"]="TankReloadCanister",["63"]="Chem_Gun",["64"]="OrbitalWalkingBarrageSmoke",["65"]="LaserCannon",["66"]="LaserRifleIon",["67"]="TCS03Thumper",["68"]="EagleClusterbombs",["69"]="TurretMachinegun",["7"]="ExtractionBeacon",["70"]="DirectionalEnergyShield",["71"]="ArcThrower",["72"]="TurretRocket_PresidentReward",["73"]="ProspectingDrill",["74"]="DropoffCargoContainer",["75"]="DropoffBugPlug",["76"]="DroneMG",["77"]="OrbitalSmoke",["78"]="FafMissileLauncher",["79"]="CyborgCarryData",["8"]="TurretFlamethrower",["80"]="HealthPackRack",["81"]="ShoulderMountedCamera",["82"]="CarryData",["83"]="GrenadeLauncher",["84"]="Energy_Weapon_Shark",["85"]="Machinegun_PresidentReward",["86"]="OrbitalShot",["87"]="JammedPinata",["88"]="RaiseFlag_no_clear_area",["89"]="RemoteExplosives",["9"]="TurretMannedAntiTank",["90"]="heavy_flamethrower",["91"]="DropoffCombatWalker_Breacher",["92"]="MiniMissile",["93"]="HealthPackRack_PresidentReward",["94"]="DropoffCombatWalkerLumberer",["95"]="Machinegun",["96"]="Tutorial_ReinforcementBeacon",["97"]="DropoffPoisonDrill",["98"]="TankReloadAT",["99"]="BallisticShield"},["peer"]=0,["poolCount"]=16,["poolUses"]=292628,["recordCount"]=186368,["recordStride"]=5824,["reinforceActive"]=8,["reinforceCooldown"]=80,["reinforceType"]=127,["type"]=0,["uses"]=4},["strikes"]={["bombardment"]={["active"]=32,["buckets"]=46,["copies"]=176,["f"]={["areaSize"]=36,["bombInterval"]=8,["bombJitter"]=12,["fireHeight"]=44,["initialDelay"]=0,["numBombs"]=4,["numSalvos"]=24,["salvoInterval"]=28,["salvoJitter"]=32,["speed"]=96,["startDelay"]=128,["startHalf"]=40,["types"]=64,["walkAngle"]=132,["wanderMax"]=20,["wanderMin"]=16},["global"]=47062696,["header"]=736,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["heading"]=20,["perSalvo"]=0,["pos"]=8,["salvoCount"]=4,["seed"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["centre"]=20,["fired"]=0,["projCount"]=76,["projIndex"]=72,["rng"]=32,["salvoTimer"]=16,["salvos"]=12,["shells"]=4,["timer"]=8,["velocity"]=40},["rowStride"]=112,["rows"]=88,["slot"]=15811912,["stride"]=192},["descriptor"]={["payloadCount"]=160,["payloads"]=152},["eagle"]={["active"]=32,["buckets"]=22,["copies"]=176,["f"]={["bombInterval"]=56,["fireDuration"]=52,["pattern"]=20,["payload"]=16,["projectile"]=24,["strafeLength"]=124},["global"]=47060992,["header"]=352,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["attack"]=12,["start"]=0,["stratagem"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["aim"]=84,["position"]=120,["progress"]=196,["state"]=8,["stratagem"]=300,["thrower"]=4},["rowStride"]=312,["rows"]=88,["slot"]=15812928,["stride"]=336},["explosion"]={["inner"]=16,["outer"]=20,["stagger"]=24},["orbital"]={["active"]=72,["buckets"]=4,["copies"]=216,["f"]={["duration"]=460,["projectile"]=532,["searchRadius"]=472,["speed"]=468,["zoneShape"]=484,["zoneSize"]=488},["global"]=47061424,["header"]=64,["override"]=152,["overrideCap"]=160,["overrideEmpty"]=164,["overrideMult"]=168,["owned"]=76,["paramStride"]=44,["params"]=136,["records"]=112,["row"]={["beam"]=0,["origin"]=12,["railTimer"]=976,["startDelay"]=112,["stratagem"]=980,["timeLeft"]=108},["rowStride"]=1024,["rows"]=128,["slot"]=15812832,["stride"]=568},["patterns"]={["count"]=8,["max"]=12,["stride"]=100,["table"]=46429760},["projectiles"]={["explosion"]=144,["speed"]=32,["table"]=51916400},["record"]={["entity"]=8,["flags"]=20,["hash"]=0},["root"]=47071672,["stat"]={["area"]=6,["cap"]=32,["defaults"]=33333264,["empty"]=36,["global"]=47062144,["ids"]=4,["mult"]=40,["rowStride"]=56,["rows"]=64,["slots"]=6,["table"]=24,["values"]=32}},["weaponState"]={["ability"]={["f"]={["active"]=16,["elapsed"]=8,["id"]=0,["speed"]=12},["global"]=47060976,["map"]=24,["rows"]=56,["stride"]=224},["backpackSlot"]=12,["charge"]={["global"]=47062504,["map"]=32,["rows"]=64,["stride"]=40},["deposit"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=96,["registry"]=15811776,["rows"]=160,["stride"]=152},["global"]=47060888,["map"]=32,["refs"]=56,["rows"]=80,["s"]={["max"]=0},["stride"]=8},["flags"]={["rows"]=80,["stride"]=40},["heat"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=104,["registry"]=15812496,["rows"]=168,["stride"]=592},["display"]=80,["displayStride"]=72,["f"]={["charge"]=12,["charging"]=16,["heat"]=4,["locked"]=8,["sinks"]=0,["temperature"]=4},["global"]=47062792,["map"]=40,["refs"]=64,["s"]={["base"]=112,["max"]=96,["overheat"]=104,["unlock"]=100,["warn"]=108},["sync"]=88,["syncStride"]=12},["noEntity"]=48496312,["reload"]={["cfg"]={["base"]=8128,["buckets"]=508,["map"]=96,["registry"]=15811256,["rows"]=160,["stride"]=80},["global"]=47062064,["map"]=32,["phase"]=80,["refs"]=56,["s"]={["ability"]=4,["backpackFed"]=60}},["wield"]={["global"]=47061216,["map"]=24,["rows"]=56},["world"]=47071672},["weapons"]={["global"]=47061008,["table"]=40}}},["6B071448:0356E000:6B06E80F"]={["build"]="dump20261208",["events"]={["corpses"]={["count"]=24,["descriptors"]=64,["global"]=49040744,["origin"]=64,["records"]=72,["stride"]=80},["destruction"]={["count"]=12,["descriptors"]=16432,["flags"]=8,["global"]=49039752,["holes"]={["095686275A113614"]="shrieker",["0DF874E208040D2F"]="base",["36CC8EAD2BB18D78"]="hiveguard",["3A2CEF12ED32A088"]="bile_titan",["4776A1CF3F19A13B"]="stalker",["7E4C6B45BCC45C3F"]="warrior_captive",["8901F188DB366B4B"]="scavenger",["8C31B749759CBD61"]="warrior",["97DD3178E9F0AB70"]="prowler",["9B58C95349D051F9"]="spitter",["9D8632A79C2D9789"]="warrior_tutorial",["B6A181ADCF547AEB"]="warrior_ceiling",["BC2AF8548C6D5E06"]="hunter",["D666AA61D804D311"]="scavenger_captive",["F78BF0FF5C62140D"]="boomer"},["levelUnit"]={["method"]=2730608,["methodBytes"]="488d4148c3",["sceneGraphOffset"]=72,["vtable"]=24237216},["maxInstances"]=1024,["records"]=810872,["stage"]=7,["stride"]=12,["unit"]=0,["world"]=50380224,["worldIndex"]=24624},["engine"]={["entities"]=29113856,["indexMask"]=4194303,["poses"]=40,["sceneGraphMethod"]=2676032,["sceneGraphMethodBytes"]="488d4160c3",["sceneGraphOffset"]=96,["sceneGraphSlot"]=232,["translation"]=48,["unitCount"]=152,["unitGenerations"]=160,["unitId"]=8,["unitObjects"]=136,["unitVtable"]=24236352,["units"]=28051640},["entities"]={["descriptorEntity"]=8,["descriptorStride"]=24,["descriptors"]=16357592,["global"]=49050744,["map"]=16259184,["none"]=50477532},["explosion"]={["capacity"]=256,["count"]=32,["entry"]=40,["entryCreditor"]=24,["entryOwner"]=20,["entrySource"]=16,["entryType"]=12,["kicked"]=36,["perFrame"]=8,["queue"]=50380280,["settingsTable"]=53908464,["stride"]=152,["typeBound"]=446},["health"]={["buckets"]=4144,["capacity"]=4112,["descriptor"]={["entity"]=8,["flags"]=20,["goid"]=16,["size"]=24,["type"]=0,["unit"]=12},["descriptors"]=4168,["extArray"]=4192,["extFields"]={["maxHealth"]=16},["extStride"]=24,["global"]=49040056,["hashCapacity"]=4152,["hashEmpty"]=4156,["hashMultiplier"]=4160,["header"]=4112,["headerSize"]=88,["live"]=4128,["record"]={["downCreditor"]=72,["downDealer"]=64,["downOwner"]=60,["health"]=20,["lastCreditor"]=48,["lastOwner"]=68,["life"]=400,["sinceDamage"]=408},["records"]=4184,["settings"]={["base"]=16768,["buckets"]=1048,["overrideArray"]=4272,["overrideMap"]=4208,["registry"]=16225568,["stride"]=22072,["zoneConstitution"]=748,["zoneMax"]=744,["zoneName"]=608,["zoneStride"]=552},["stride"]=424,["zones"]={["array"]=240,["count"]=38}},["playerAvatars"]={["avatarId"]=936,["avatarIdStride"]=32,["entities"]=49050744,["entityBase"]=16357600,["entityStride"]=24,["lifecycle"]=736,["lifecycleNames"]={["2"]="waiting_for_respawn",["3"]="spawned"},["lifecycleStride"]=56,["mapCapacity"]=16291984,["mapEmpty"]=16291988,["mapMultiplier"]=16291992,["mapSlots"]=16291976,["noNetworkId"]=32767},["players"]={["count"]=132,["descriptorEntity"]=8,["descriptors"]=232,["global"]=49039512,["localPeer"]=45976,["localUser"]=50446736,["maxPlayers"]=4,["peerStride"]=56,["peers"]=712},["state"]={["descriptorEntity"]=8,["descriptorFlags"]=20,["game"]=49039152,["gameMode"]=49040080,["gameModeCount"]=8,["gameModeDescriptor"]=56,["gameModeType"]=64,["mission"]=4,["modeNames"]={"None","Mission","Horde","Opportunity","Tutorial","Blitz","Gloom","Infiltration"},["names"]={"None","Splash","TitleScreen","Ship","Mission","PrepareShip","PrepareMission","PrepareTestLevel","PrepareDebugMission"},["state"]=713484},["stats"]={["entryStride"]=20,["entryValue"]=4,["indexCapacity"]=228704,["indexEmpty"]=228708,["indexMultiplier"]=228712,["indexSlots"]=228696,["keys"]={["dealt_damage"]=1551509808,["dealt_kills"]=3566519756,["projectiles_fired"]=1448579290,["projectiles_hit"]=2306495825,["received_deaths"]=2641135157},["maxPlayers"]=4,["recordBase"]=228760,["recordStride"]=40,["score"]=49041208,["sourceBlocks"]=64,["sourceEntries"]=8,["sourceEntryCount"]=16,["sourceStride"]=328,["sources"]=24,["tableCapacity"]=8,["tableEmpty"]=12,["tableEntries"]=0,["tableMultiplier"]=16},["wielder"]={["slotCount"]=5,["slotStride"]=80,["slots"]=96,["stride"]=464,["wielder"]=49039440,["wielderHash"]=48}},["identity"]={["exe"]={["size"]=44068864,["stamp"]=1795614735},["game"]={["size"]=56025088,["stamp"]=1795626056}},["player"]={["aim"]={["aimingBit"]=19,["blockBit"]=46,["camera"]=50380288,["cameraAim"]=5536360,["cameraAimStride"]=120,["cameraForward"]=28,["cameraPos"]=60,["depth"]=236,["flags"]=5499080,["frozen"]=5494962,["impact"]=12,["screen"]=228,["target"]=0,["weaponData"]=49041728,["weaponDataMap"]=48,["weaponDataRows"]=88,["weaponDataStride"]=1008},["backpacks"]={["attach"]={["global"]=49040072,["map"]=24,["parent"]=0,["rows"]=56,["stride"]=172},["controller"]={["active"]=0,["global"]=49040448,["map"]=24,["rows"]=64,["shield"]=4,["stride"]=8},["deposit"]={["drone"]=4},["displacement"]={["cfg"]={["base"]=32,["buckets"]=2,["map"]=96,["registry"]=16226216,["rows"]=160,["stride"]=632},["global"]=49041184,["heat"]=80,["map"]=32,["s"]={["cool"]=152,["perWarp"]=148,["warn"]=144}},["explosive"]={["f"]={["armed"]=24,["detonated"]=1,["fuse"]=28,["started"]=32},["global"]=49040216,["l"]={["remaining"]=8,["running"]=1},["local"]=96,["localStride"]=64,["map"]=56,["sync"]=104,["syncStride"]=40},["jumppack"]={["active"]=0,["cfg"]={["base"]=96,["buckets"]=6,["map"]=96,["registry"]=16225896,["rows"]=160,["stride"]=280},["global"]=49041424,["map"]=32,["s"]={["hover"]=153},["state"]=80,["stateStride"]=5,["thrust"]=4},["mount"]={["count"]=0,["global"]=49039464,["ids"]=4,["map"]=32,["max"]=5,["sync"]=80,["syncStride"]=24},["recharge"]={["cfg"]={["base"]=96,["buckets"]=6,["map"]=88,["registry"]=16224600,["rows"]=152,["stride"]=4},["global"]=49040280,["map"]=32,["s"]={["max"]=0},["value"]=72},["shield"]={["cfg"]={["base"]=512,["buckets"]=32,["map"]=104,["registry"]=16224536,["rows"]=168,["stride"]=296},["f"]={["broken"]=2,["enabled"]=0,["recharging"]=3,["up"]=1,["value"]=4},["global"]=49039960,["l"]={["delay"]=8},["local"]=80,["localStride"]=96,["map"]=48,["s"]={["delayBreak"]=28,["delayHit"]=24,["max"]=12,["rate"]=32},["sync"]=88,["syncStride"]=20}},["balls"]={["activated"]=44,["beacon"]=28,["capacity"]=40,["descEntity"]=8,["descFlags"]=20,["descNetwork"]=16,["descriptors"]=96,["global"]=49040096,["index"]=12,["live"]=52,["owned"]=56,["rowStride"]=64,["rows"]=120,["target"]=16,["thrower"]=48},["buffs"]={["boosters"]={["count"]=24,["grant"]=4,["hash"]=0,["loc"]=16,["stride"]=56,["table"]=48849728},["history"]={["booster"]=360,["count"]=191744,["global"]=50446568,["inactive"]=40,["peer"]=0,["received"]=44,["stride"]=5992},["status"]={["e"]={["duration"]=16,["elapsed"]=12,["intensity"]=24,["linger"]=8,["slot"]=4,["stacks"]=28,["type"]=0},["entries"]=1328,["entryMax"]=45,["entryStride"]=48,["global"]=49039952,["live"]=4820,["map"]=4832,["maskStride"]=4784,["masks"]=4872,["refs"]=4856,["slots"]=8,["stacks"]=128,["timerCount"]=8,["timerStride"]=3576,["timers"]=4864,["types"]=76},["team"]={["global"]=49040776,["list"]=20,["slots"]=4}},["getters"]={["capacity"]=7896256,["grenades_max"]=10561808,["mags"]=7900048,["mags_max"]=7900640,["rounds"]=7894576,["stims_max"]=10562304},["health"]={["current"]=20,["ext"]=48,["extStride"]=24,["global"]=49040056,["life"]=400,["max"]=16,["recordEntity"]=8,["recordUnit"]=12,["records"]=24,["rows"]=40,["stride"]=424,["table"]=4144},["inventory"]={["category"]=36,["global"]=49040232,["grenades"]=0,["heldSlot"]={["1"]=0,["2"]=4,["3"]=8,["4"]=16,["5"]=28,["6"]=32,["7"]=16,["8"]=12},["override"]={["category"]=5496040,["descriptors"]=272,["flag"]=20,["global"]=49041792,["map"]=248,["stride"]=4728},["rowStride"]=56,["rows"]=80,["slotNames"]={["0"]="primary",["12"]="slot_0C",["16"]="held_item",["4"]="secondary",["8"]="support"},["stims"]=4,["sync"]=88,["syncStride"]=8,["table"]=40},["lobby"]={["browser"]=127024,["hostPeer"]=45992,["lm"]={["active"]=7078,["count"]=7088,["handle"]=0,["memberMax"]=4,["members"]=7000,["propCount"]=27,["propStride"]=257,["props"]=56,["ready"]=3,["state"]=7084},["localPeer"]=45976,["manager"]=119928,["mode"]={["a"]=49039160,["aOff"]=40,["b"]=49042040,["bOff"]=9},["players"]=91024,["search"]={["array"]=160,["cap"]=156,["count"]=152,["keyLen"]=13,["keys"]=28,["max"]=50,["owner"]=0,["propCount"]=24,["propMax"]=30,["refreshing"]=176,["size"]=2344,["valueLen"]=64,["values"]=418},["session"]=50446736},["marks"]={["descriptors"]=56,["flag"]=16,["global"]=49039488,["map"]=32,["rows"]=64,["stride"]=24,["time"]=8},["names"]={["count"]=8,["global"]=50446712,["name"]=8,["nameMax"]=129,["peer"]=0,["stride"]=192},["pool"]={["combo"]={["base"]=224,["slotCount"]=4,["slotN"]=8,["slotStride"]=12,["slotsEnd"]=96,["stride"]=280,["techMax"]=240,["techMin"]=236,["techWeightStride"]=8,["techWeights"]=160},["diff"]={["fallback"]={["bots"]=600,["default"]=564,["illuminate"]=636,["x"]=32},["picks"]=272,["pool"]={["bots"]=372,["default"]=276,["illuminate"]=468,["onlyIfEmpty"]=8,["stride"]=12,["weight"]=4},["stride"]=816,["table"]=48379488,["tech"]=236},["effdef"]={["category"]=4,["coef"]=52,["count"]=65544,["entries"]=8,["global"]=50446392,["key2"]=8,["stride"]=64,["subtype"]=40,["subtypeGroup"]=2,["type"]=24,["typeTag"]=13,["value"]=32},["effq"]={["catCombos"]=72,["catTags"]=40,["max"]=128},["entry"]={["difficulty"]=60,["difficultyKey"]=60,["flag40"]=64,["missionId"]=44,["opIndex"]=40,["seed"]=52,["template"]=48},["flags"]={["gateA"]=12617,["gateB"]=12629,["global"]=49039152},["glist"]={["count"]=12544,["entriesFixed"]=32,["entryStride"]=392,["global"]=50380264,["itemCount"]=80,["itemStride"]=16,["itemTypeCoef"]=15,["itemTypeTag"]=17,["itemValue"]=4,["maxValues"]=32,["required"]=92,["scope"]=84,["target"]=88},["gmod"]={["idCount"]=2348,["ids"]=2336,["planetCount"]=2480,["planets"]=2352},["hash"]={["cullSeed0"]=3781555287,["cullSeed1"]=3964548889,["maxDiffSeed0"]=2938211500,["maxDiffSeed1"]=4205559465,["mul"]=1540483477,["shift"]=24},["m"]={["difficulty"]=17,["race"]=16,["seed"]=8},["map"]={["dst"]=16,["prio"]=40,["rounds"]=5,["src"]=8,["stride"]=48,["tag"]=0,["techMax"]=36,["techMin"]=32},["maxDiff"]={["default"]=10},["obj"]={["count"]=152,["entitiesN"]=8,["entitiesOfFirst"]=48790136,["stride"]=160,["table"]=48790048},["op"]={["missionCount"]=84,["missionIdx"]=85,["planet"]=16,["region"]=24,["status"]=72,["type"]=28,["typeMax"]=14,["valid"]=52},["planner"]={["set"]=102044,["tech"]=102028},["regionObj"]={["count"]=96,["list"]=88},["regionType"]={["table"]=48767328},["roster"]={["bots"]=35693456,["bugs"]=35693632,["combos0"]=32,["combos0N"]=40,["combos7"]=144,["combos7N"]=152,["illuminate"]=35241936,["map"]=16,["mapN"]=24,["neutral"]=35692400,["neutralCount"]=27,["neutralRows"]=48679584,["rowCount"]=8,["rowStride"]=128},["row"]={["entity"]=8,["forced"]=120,["tagsAny"]=88,["tagsExclRel"]=16,["weights"]=48},["session"]={["gate"]=92142,["global"]=50446736},["set"]={["cap"]=16,["count"]=64},["settings"]={["cap"]=8,["empty"]=12,["entryStrideA"]=3,["entryStrideB"]=16,["global"]=50446472,["mult"]=16,["result"]=8,["retType"]=12,["retValue"]=16,["tableA"]=73848,["tableB"]=49232,["typeInt"]=6},["state"]={["template"]=58},["tmpl"]={["category"]=52,["categorySpecial"]=2,["exclude"]=20,["excludeN"]=8,["missionCategory"]=52,["objN"]=32,["objStride"]=24,["objectives"]=53555904,["race"]=8,["specialKey"]=864,["specialTag"]=1101324148,["stride"]=896,["table"]=53555840},["typeMod"]={["stride"]=84,["table"]=35162672},["vocab"]={["count"]=36,["table"]=35765760},["w2"]={["events"]={["count"]=514836,["idCount"]=514700,["ids"]=514668,["planet"]=514664,["stride"]=44},["gmods"]={["base"]=470104,["count"]=510040,["stride"]=2496},["planetFx"]={["count"]=287080,["ids"]=286952},["planetFxStride"]=304,["planetRow"]={["effCount"]=200,["effIds"]=184},["planetRowStride"]=280,["region"]={["key"]=8},["regionCount"]=155672,["regionStride"]=24,["regions"]=143384},["war"]={["curOpRow"]=1608864,["curPlanet"]=1608856,["curPlanetW2"]=515168,["entries"]=1062416,["entryCount"]=1087496,["entryStride"]=76,["global"]=50446728,["opMax"]=110,["opRows"]=1052288,["opStride"]=92,["planetCount"]=1237068,["planetDisabled"]=1093892,["planetOwnerA"]=1380476,["planetOwnerB"]=1380504,["planetStride2"]=304,["regionKeyCount"]=2146568,["regionKeys"]=2146560,["regionObjs"]=2146552,["w2"]=1093688}},["squadAmmo"]={["heat"]={["sinksMax"]=92},["inventory"]={["grenades"]=0,["stims"]=4,["stock"]=88,["stockStride"]=8},["magazine"]={["cfg"]={["base"]=9408,["buckets"]=588,["map"]=96,["registry"]=16223776,["rows"]=160,["stride"]=160},["f"]={["chamber"]=8,["mags"]=0,["rounds"]=4},["global"]=49039992,["map"]=32,["s"]={["capacity"]=136,["chambered"]=156,["magsMax"]=148},["sync"]=80,["syncStride"]=12},["modifier"]={["count"]=0,["global"]=49041176,["ids"]=4,["magStat"]=12,["map"]=24,["rows"]=64,["stride"]=56,["values"]=32},["rounds"]={["cfg"]={["base"]=832,["buckets"]=52,["map"]=104,["registry"]=16226360,["rows"]=168,["stride"]=136},["f"]={["ammoType"]=4,["chamber"]=16,["mags"]=0,["roundsA"]=8,["roundsB"]=12},["global"]=49041744,["map"]=40,["s"]={["capA"]=72,["capA2"]=96,["capB"]=76,["capB2"]=100,["chambered"]=104,["magsMax"]=80,["magsStep"]=92,["typeA"]=64,["typeB"]=68},["sync"]=88,["syncStride"]=20},["weapons"]={["flagStride"]=40,["flags"]=80,["refs"]=64}},["stratagems"]={["arrival"]=32,["clock"]=49039160,["clockNow"]=24,["cooldownEnd"]=24,["count"]=1984,["descriptor"]={["callIn"]=68,["category"]=44,["codeCount"]=56,["codes"]=48,["cooldown"]=88,["cooldownType"]=132,["flags1"]=112,["id"]=4,["uses"]=64},["descriptorCount"]=168,["descriptors"]=53902992,["entries"]=448,["entryStride"]=48,["granted"]=9,["history"]=50446568,["lastUsed"]=16,["maxEntries"]=16,["maxRecords"]=32,["nameTable"]=35725136,["names"]={["0"]="None",["1"]="DropoffTank",["10"]="DropoffCombatWalker_Autocannon",["100"]="DropoffCombatWalkerLumberer",["101"]="Machinegun",["102"]="Tutorial_ReinforcementBeacon",["103"]="DropoffPoisonDrill",["104"]="TankReloadAT",["105"]="BallisticShield",["106"]="FafMissileLauncherHelghast",["107"]="EmergencyExtractionBeacon",["108"]="Expendable_Machinegun",["109"]="BomberGunpods",["11"]="RaiseFlag",["110"]="Melee_Sledge_Hammer",["111"]="AmmoBackpack",["112"]="MobileCommsRelay",["113"]="CarpetBomb",["114"]="TurretTesla",["115"]="BomberCarpet500",["116"]="DropoffFrv",["117"]="OrbitalNapalmBarrage",["118"]="OrbitalLaser",["119"]="Scrambler",["12"]="MineDeployer_AntiTank",["120"]="AmmoRack_PresidentReward",["121"]="Minigun",["122"]="ImmediateExtractionBeacon",["123"]="Flamethrower",["124"]="harpoon_gun",["125"]="BomberCarpetWasp",["126"]="Melee_Flag",["127"]="Drone_Laser_Rifle",["128"]="DropoffSEAFSquad",["129"]="TurretMortar",["13"]="LightMachinegun",["130"]="OrbitalShell",["131"]="MineDeployer",["132"]="HellbombBackpack",["133"]="TurretMachinegunGPMG",["134"]="SpireSterilizer",["135"]="CallInDestroyer",["136"]="ReinforcementBeacon",["137"]="OrbitalBarrage",["138"]="DropoffFrv_Flamer_Booster",["139"]="EagleAirstrikeGas",["14"]="C4",["140"]="BomberSmoke",["141"]="BeltFedGrenadeLauncher",["142"]="UploadDiscovery",["143"]="DrillingCharge",["144"]="Piercer_Rifle_Sting",["145"]="Recoilless",["146"]="GrenadeLauncherTactical",["147"]="Nuke",["148"]="EagleAirstrikeNapalm",["149"]="JumppackBackpack",["15"]="DropoffFrv_Gunner_Booster",["150"]="DropoffFrv_Flamer",["151"]="OrbitalStrike",["152"]="TurretAutocannon",["153"]="DropoffSpecialCargoContainer",["154"]="MineDeployer_IncendiaryMines",["155"]="BomberRearm",["156"]="BomberNuke",["157"]="EagleRocket",["158"]="Sniper",["159"]="OrbitalConfetti",["16"]="LATOneshot_Booster",["160"]="Drone_GASPROJECTOR",["161"]="JumppackBackpack_PresidentReward",["162"]="TurretManned",["163"]="SOSBeacon",["164"]="EagleMissile",["165"]="LATOneshot",["166"]="Extract",["167"]="LaserPulseCannon",["17"]="ExpendableMassiveRocketLauncher",["18"]="BugThumper",["19"]="EagleAirstrike",["2"]="Drone_Stun",["20"]="BomberGas",["21"]="SeismicProbe",["22"]="MedicBackpack_PresidentReward",["23"]="OrbitalWalkingBarrage",["24"]="EnergyShield",["25"]="TurretLaserCannon",["26"]="DisplacementBackpack",["27"]="AutomaticCannon",["28"]="DropoffFrv_Supply",["29"]="DropoffCombatWalker",["3"]="EagleBomb",["30"]="SniperRifleDuo",["31"]="SEAF_Gun",["32"]="DarkFluidBackpack",["33"]="EagleCAS",["34"]="MissionHellbombBackpack",["35"]="Heavy_Mg",["36"]="AmmoRack",["37"]="OrbitalStun",["38"]="EagleStrafe",["39"]="OilRigExtract",["4"]="OrbitalGatlingBarrage",["40"]="DropoffCombatWalker_PresidentReward",["41"]="EagleAirstrikeSmoke",["42"]="ExpendableNapalmLauncher",["43"]="Tutorial_Extract",["44"]="OrbitalGas",["45"]="DropoffHellbomb",["46"]="BomberCarpetNapalm",["47"]="EnergyShieldBackpack",["48"]="TurretMortar_Staticfield",["49"]="PlasmaBlaster",["5"]="OrbitalIlluminationFlare",["50"]="MineDeployer_GasMines",["51"]="TankReloadHE",["52"]="DataJack",["53"]="EagleFlyBy",["54"]="EagleRearm",["55"]="DropoffTankStorm",["56"]="Melee_Chainsaw_Greatsword",["57"]="TurretMortar_Gas",["58"]="TurretRocket",["59"]="Air_Burst_Rocket_Launcher",["6"]="LaserGuidedMissileLauncher",["60"]="HoverpackBackpack",["61"]="Railgun",["62"]="Drone_FLAMETHROWER",["63"]="OrbitalRailcannon",["64"]="CarryableBombSting",["65"]="Cover_Grenade_Launcher",["66"]="TankReloadCanister",["67"]="Chem_Gun",["68"]="OrbitalWalkingBarrageSmoke",["69"]="LaserCannon",["7"]="ExtractionBeacon",["70"]="LaserRifleIon",["71"]="TCS03Thumper",["72"]="EagleClusterbombs",["73"]="TurretMachinegun",["74"]="DirectionalEnergyShield",["75"]="ArcThrower",["76"]="TurretRocket_PresidentReward",["77"]="DropoffFrv_Supply_Booster",["78"]="ProspectingDrill",["79"]="BomberCarpetBomb",["8"]="TurretFlamethrower",["80"]="DropoffCargoContainer",["81"]="DropoffBugPlug",["82"]="DroneMG",["83"]="OrbitalSmoke",["84"]="FafMissileLauncher",["85"]="CyborgCarryData",["86"]="HealthPackRack",["87"]="ShoulderMountedCamera",["88"]="CarryData",["89"]="GrenadeLauncher",["9"]="TurretMannedAntiTank",["90"]="Energy_Weapon_Shark",["91"]="Machinegun_PresidentReward",["92"]="OrbitalShot",["93"]="JammedPinata",["94"]="RaiseFlag_no_clear_area",["95"]="RemoteExplosives",["96"]="heavy_flamethrower",["97"]="DropoffCombatWalker_Breacher",["98"]="MiniMissile",["99"]="HealthPackRack_PresidentReward"},["peer"]=0,["poolCount"]=16,["poolUses"]=300052,["recordCount"]=191744,["recordStride"]=5992,["reinforceActive"]=8,["reinforceCooldown"]=80,["reinforceType"]=136,["type"]=0,["uses"]=4},["strikes"]={["bombardment"]={["active"]=32,["buckets"]=48,["copies"]=176,["f"]={["areaSize"]=36,["bombInterval"]=8,["bombJitter"]=12,["fireHeight"]=44,["initialDelay"]=0,["numBombs"]=4,["numSalvos"]=24,["salvoInterval"]=28,["salvoJitter"]=32,["speed"]=96,["startDelay"]=128,["startHalf"]=40,["types"]=64,["walkAngle"]=132,["wanderMax"]=20,["wanderMin"]=16},["global"]=49041736,["header"]=768,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["heading"]=20,["perSalvo"]=0,["pos"]=8,["salvoCount"]=4,["seed"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["centre"]=28,["fired"]=8,["projCount"]=84,["projIndex"]=80,["rng"]=40,["salvoTimer"]=24,["salvos"]=20,["shells"]=12,["timer"]=16,["velocity"]=48},["rowStride"]=136,["rows"]=88,["slot"]=16225400,["stride"]=216},["descriptor"]={["payloadCount"]=144,["payloads"]=136},["eagle"]={["active"]=32,["buckets"]=42,["copies"]=176,["f"]={["bombInterval"]=56,["fireDuration"]=52,["pattern"]=20,["payload"]=16,["projectile"]=24,["strafeLength"]=124},["global"]=49040000,["header"]=672,["override"]=112,["overrideCap"]=120,["overrideEmpty"]=124,["overrideMult"]=128,["owned"]=36,["param"]={["attack"]=12,["start"]=0,["stratagem"]=24},["paramStride"]=28,["params"]=96,["records"]=72,["row"]={["aim"]=84,["position"]=120,["progress"]=196,["state"]=8,["stratagem"]=false,["thrower"]=4},["rowStride"]=308,["rows"]=88,["slot"]=16226344,["stride"]=336},["explosion"]={["inner"]=16,["outer"]=20,["stagger"]=24},["orbital"]={["active"]=72,["buckets"]=6,["copies"]=216,["f"]={["duration"]=460,["projectile"]=532,["searchRadius"]=472,["speed"]=468,["zoneShape"]=484,["zoneSize"]=488},["global"]=49040432,["header"]=96,["override"]=152,["overrideCap"]=160,["overrideEmpty"]=164,["overrideMult"]=168,["owned"]=76,["paramStride"]=44,["params"]=136,["records"]=112,["row"]={["beam"]=0,["origin"]=12,["railTimer"]=976,["startDelay"]=112,["stratagem"]=980,["timeLeft"]=108},["rowStride"]=1024,["rows"]=128,["slot"]=16226240,["stride"]=568},["patterns"]={["count"]=8,["max"]=12,["stride"]=100,["table"]=48392736},["projectiles"]={["explosion"]=144,["speed"]=32,["table"]=53884208},["record"]={["entity"]=8,["flags"]=20,["hash"]=0},["root"]=49050744,["stat"]={["area"]=6,["cap"]=32,["defaults"]=35154288,["empty"]=36,["global"]=49041176,["ids"]=4,["mult"]=40,["rowStride"]=56,["rows"]=64,["slots"]=6,["table"]=24,["values"]=32}},["weaponState"]={["ability"]={["f"]={["active"]=16,["elapsed"]=8,["id"]=0,["speed"]=12},["global"]=49039984,["map"]=24,["rows"]=56,["stride"]=224},["backpackSlot"]=12,["charge"]={["global"]=49041544,["map"]=32,["rows"]=64,["stride"]=40},["deposit"]={["cfg"]={["base"]=960,["buckets"]=60,["map"]=96,["registry"]=16225232,["rows"]=160,["stride"]=152},["global"]=49039904,["map"]=32,["refs"]=56,["rows"]=80,["s"]={["max"]=0},["stride"]=8},["flags"]={["rows"]=80,["stride"]=40},["heat"]={["cfg"]={["base"]=1024,["buckets"]=64,["map"]=104,["registry"]=16225912,["rows"]=168,["stride"]=592},["display"]=80,["displayStride"]=72,["f"]={["charge"]=12,["charging"]=16,["heat"]=4,["locked"]=8,["sinks"]=0,["temperature"]=4},["global"]=49041832,["map"]=40,["refs"]=64,["s"]={["base"]=112,["max"]=96,["overheat"]=104,["unlock"]=100,["warn"]=108},["sync"]=88,["syncStride"]=12},["noEntity"]=50478360,["reload"]={["cfg"]={["base"]=8384,["buckets"]=524,["map"]=96,["registry"]=16224768,["rows"]=160,["stride"]=80},["global"]=49041096,["map"]=32,["phase"]=80,["refs"]=56,["s"]={["ability"]=4,["backpackFed"]=60}},["wield"]={["global"]=49040224,["map"]=24,["rows"]=56},["world"]=49050744},["weapons"]={["global"]=49040016,["table"]=40}}}}
]==],
    hdh_catalog = [==[
-- HD2 Data Hub entity / explosion catalogue (from the BFV MDL3 port mdl3.2 generated data)
local events=(function()
-- Event entity catalog (unresolved entries dropped: handles synthesise the same identity); mod/tools/gen_native.py.
return {["entities"]={["0002BA767DF856F3"]={["display"]="Marauder",["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_tier_3",["kill"]=true,["kind"]="enemy",["name"]="Marauder"},["021EAECF4CA267DC"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_seaf_civ",["kill"]=false,["name"]="cha_seaf_civ"},["03C74D93700C884D"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drilling_charge",["kill"]=false,["name"]="drilling_charge"},["06D3C4720E642FC1"]={["id"]="enemy/v1/terminids/embryo_01",["kill"]=false,["kind"]="structure",["name"]="embryo_01"},["0736BEE2D6328726"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_flamethrower",["kill"]=false,["name"]="combat_walker_flamethrower"},["0800B8C12FF96A8E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_cover",["kill"]=false,["name"]="weapon_rack_cover"},["0807D288AD22601B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_drone_mg",["kill"]=false,["name"]="weapon_rack_drone_mg"},["0883366204E1CCC5"]={["display"]="Gazer",["id"]="enemy/v1/illuminate/turret_01",["kill"]=false,["kind"]="structure",["name"]="Gazer"},["089833D2880D9E06"]={["id"]="entity/v1/unresolved/089833D2880D9E06",["kill"]=true},["08E6FFC2474287BD"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_guy_staff_tier_2",["kill"]=true,["kind"]="enemy",["name"]="illuminate_guy_staff_tier_2"},["08F6089289C83D22"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_turret",["kill"]=false,["name"]="combat_walker_turret"},["09183066C4EBCE28"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_directional_energy_shield",["kill"]=false,["name"]="weapon_rack_directional_energy_shield"},["095686275A113614"]={["id"]="enemy/v1/terminids/bug_spawner_shrieker",["kill"]=false,["kind"]="structure",["name"]="bug_spawner_shrieker"},["09DFB04B2E578BC3"]={["id"]="entity/v1/unresolved/09DFB04B2E578BC3",["kill"]=true},["09FE0BE51A23396C"]={["faction"]="automatons",["id"]="enemy/v1/automatons/cyborg_elite_female",["kill"]=true,["kind"]="enemy",["name"]="cyborg_elite_female"},["0A60397B7409995E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_faf_missile_launcher_helghast",["kill"]=false,["name"]="weapon_rack_faf_missile_launcher_helghast"},["0AB7B92B131C228C"]={["display"]="Rupture Charger",["faction"]="terminids",["id"]="enemy/v1/terminids/charger_burrower",["kill"]=true,["kind"]="enemy",["name"]="Rupture Charger"},["0AC9CDDBE8C64851"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_c4_charge_backpack",["kill"]=false,["name"]="weapon_rack_c4_charge_backpack"},["0ADC9F9173AD8E1D"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/corrupted_v2",["kill"]=true,["kind"]="enemy",["name"]="corrupted_v2"},["0BD0F9D59048E9D1"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_gunpods",["kill"]=false,["name"]="eagle_gunpods"},["0C8257D1C0255593"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/expandable_cover_grenade_launcher",["kill"]=false,["name"]="expandable_cover_grenade_launcher"},["0DC7A18342B62BEC"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_lat_oneshot",["kill"]=false,["name"]="weapon_rack_lat_oneshot"},["0E977C49DB7604F9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/manned_turret",["kill"]=false,["name"]="manned_turret"},["0E9D35CD5C0217C2"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_jammed_pinata_empty",["kill"]=false,["name"]="weapon_rack_jammed_pinata_empty"},["0FD8B759412815DD"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_heavy_mg",["kill"]=false,["name"]="weapon_rack_heavy_mg"},["10081ACEF6163EF6"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_acid",["kill"]=true,["kind"]="enemy",["name"]="warrior_acid"},["130574E0FFFE0058"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/oilrig_tank",["kill"]=false,["name"]="oilrig_tank"},["137988CEA16458F7"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_suppressor",["kill"]=true,["kind"]="enemy",["name"]="lieutenant_suppressor"},["14453B8FCB040099"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_medic",["kill"]=false,["name"]="cha_battlefront_seaf_medic"},["1448D494665D01A0"]={["id"]="enemy/v1/illuminate/turret_tactical_obj",["kill"]=false,["kind"]="structure",["name"]="turret_tactical_obj"},["1449EB0752E0476E"]={["id"]="enemy/v1/illuminate/encounter_ship_landed_door_shield",["kill"]=false,["kind"]="structure",["name"]="encounter_ship_landed_door_shield"},["15031543894C3F3C"]={["id"]="enemy/v1/terminids/bug_fog_generator_tcs",["kill"]=false,["kind"]="structure",["name"]="bug_fog_generator_tcs"},["16023E554FEE830E"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_hull_mg",["kill"]=false,["kind"]="enemy",["name"]="tank_hull_mg"},["16474112801385B6"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/tank",["kill"]=false,["name"]="tank"},["17C5D12D8D5DEE2C"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_anti_tank_cannon",["kill"]=false,["name"]="combat_walker_anti_tank_cannon"},["1897BDD32105D2DC"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_ivory_legion_assault",["kill"]=true,["kind"]="enemy",["name"]="lieutenant_ivory_legion_assault"},["19E18B46EC55D94A"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_attack_ship",["kill"]=true,["kind"]="enemy",["name"]="illuminate_attack_ship"},["1A7FCDFF98C664B0"]={["display"]="Charger",["faction"]="terminids",["id"]="enemy/v1/terminids/charger",["kill"]=true,["kind"]="enemy",["name"]="Charger"},["1B3BCADABC7EF8D6"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_airstrike_smoke",["kill"]=false,["name"]="eagle_airstrike_smoke"},["1B5B9AC4F96B36E5"]={["id"]="entity/v1/unresolved/1B5B9AC4F96B36E5",["kill"]=true},["1E66EE1F6F7FD00E"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_artillery",["kill"]=true,["kind"]="enemy",["name"]="lieutenant_artillery"},["1F0A91729C0004E0"]={["display"]="Spore Burst Hunter",["faction"]="terminids",["id"]="enemy/v1/terminids/hunter_gloom",["kill"]=true,["kind"]="enemy",["name"]="Spore Burst Hunter"},["20225DEE487C9F5F"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_grenade_launcher",["kill"]=false,["name"]="weapon_rack_grenade_launcher"},["20AAFC3A504D2E5F"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_expendable_napalm_launcher",["kill"]=false,["name"]="weapon_rack_expendable_napalm_launcher"},["20B9C7734DAEAD65"]={["display"]="Veracitor",["faction"]="illuminate",["id"]="enemy/v1/illuminate/exomech_melee",["kill"]=true,["kind"]="enemy",["name"]="Veracitor"},["215CE160A17BE4CD"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_commander_jump",["kill"]=true,["kind"]="enemy",["name"]="conscript_commander_jump"},["22CC0ED4CEB9CB68"]={["id"]="enemy/v1/automatons/spawner_factory_conscript_assault",["kill"]=false,["kind"]="structure",["name"]="spawner_factory_conscript_assault"},["23A60681DD4383EC"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_base",["kill"]=false,["name"]="eagle_base"},["24ACA2B4D15D2E2F"]={["id"]="enemy/v1/neutral/power_generator",["kill"]=false,["kind"]="structure",["name"]="power_generator"},["257D805CAA7E10C0"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_shotgun",["kill"]=true,["kind"]="enemy",["name"]="conscript_shotgun"},["27BB558C893383CC"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_napalm",["kill"]=false,["name"]="eagle_napalm"},["282EB766C1FFA6A1"]={["display"]="Gunship",["faction"]="automatons",["id"]="enemy/v1/automatons/gunship",["kill"]=true,["kind"]="enemy",["name"]="Gunship"},["298C464F7F4261E3"]={["id"]="enemy/v1/automatons/command_bunker_side",["kill"]=false,["kind"]="structure",["name"]="command_bunker_side"},["29AE906EA485A7FA"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/expandable_cover",["kill"]=false,["name"]="expandable_cover"},["2A12104F2853AE16"]={["id"]="entity/v1/unresolved/2A12104F2853AE16",["kill"]=true},["2AB2507588D54B8B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_ballistic_shield_small",["kill"]=false,["name"]="weapon_rack_ballistic_shield_small"},["2B11C9E4980EC479"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/antitank_emplacement",["kill"]=false,["name"]="antitank_emplacement"},["2C1A7790C435FD67"]={["faction"]="automatons",["id"]="enemy/v1/automatons/emplacement_mg",["kill"]=false,["kind"]="structure",["name"]="emplacement_mg"},["2CF3488C4845F8BD"]={["faction"]="automatons",["id"]="enemy/v1/automatons/turret_heavycannon",["kill"]=false,["kind"]="enemy",["name"]="turret_heavycannon"},["2D85BFE3D8717FE5"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/frv_flamer",["kill"]=false,["name"]="frv_flamer"},["2EA01CB1676ACA29"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_airstrike",["kill"]=false,["name"]="eagle_airstrike"},["2F67BF9C4F560C02"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_grenade_launcher_tactical",["kill"]=false,["name"]="weapon_rack_grenade_launcher_tactical"},["30CF04B2EC8C9BD4"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_scout",["kill"]=true,["kind"]="enemy",["name"]="conscript_scout"},["30F2DEE2333F227A"]={["faction"]="automatons",["id"]="enemy/v1/automatons/spawner_jammer",["kill"]=true,["kind"]="enemy",["name"]="spawner_jammer"},["31400A6A3003E29C"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_ammo_backpack",["kill"]=false,["name"]="weapon_rack_ammo_backpack"},["31BAE74D2F064D8D"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_base",["kill"]=true,["kind"]="enemy",["name"]="tank_base"},["31C4DD88C1450282"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_lightmachinegun",["kill"]=false,["name"]="weapon_rack_lightmachinegun"},["32541FC4EC7C9CDC"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_tier_2",["kill"]=true,["kind"]="enemy",["name"]="warrior_tier_2"},["32CDEADA234FB8DF"]={["id"]="entity/v1/unresolved/32CDEADA234FB8DF",["kill"]=true},["33B3E0CE8D179EEC"]={["faction"]="automatons",["id"]="enemy/v1/automatons/equipment_backpacks_soldier_jumppack_soldier_jumppack",["kill"]=false,["kind"]="enemy",["name"]="equipment.backpacks.soldier_jumppack.soldier_jumppack"},["34DFD23365472E9E"]={["id"]="entity/v1/unresolved/34DFD23365472E9E",["kill"]=true},["35DBF54F016F3624"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_breacher",["kill"]=false,["name"]="combat_walker_breacher"},["36AA99CCE5E60146"]={["faction"]="terminids",["id"]="enemy/v1/terminids/boomer",["kill"]=true,["kind"]="enemy",["name"]="boomer"},["37079568DC86E9C6"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/rocket_turret",["kill"]=false,["name"]="rocket_turret"},["37CDE43876BA26BB"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/turret_machinegun_gpmg",["kill"]=false,["name"]="turret_machinegun_gpmg"},["38ACA665AB1D872D"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_tutorial_bot_store",["kill"]=false,["name"]="cha_tutorial_bot_store"},["397792815583DA29"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_rocket",["kill"]=false,["name"]="eagle_rocket"},["3A50B58B0553056A"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_ballistic_shield",["kill"]=false,["name"]="weapon_rack_ballistic_shield"},["3AFF5FD7D5450B99"]={["faction"]="terminids",["id"]="enemy/v1/terminids/charger_bull",["kill"]=true,["kind"]="enemy",["name"]="charger_bull"},["3CB772E481DBE9F8"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/helldiver_dummy_rts",["kill"]=false,["name"]="helldiver_dummy_rts"},["3D0E03E2D574E1CA"]={["faction"]="terminids",["id"]="enemy/v1/terminids/hunter_tier_1",["kill"]=true,["kind"]="enemy",["name"]="hunter_tier_1"},["3E0537D606438FEA"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_assault",["kill"]=true,["kind"]="enemy",["name"]="lieutenant_assault"},["3F8734AEC15B82AD"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/shuttle",["kill"]=false,["name"]="shuttle"},["4019623142351CB6"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_tier_1",["kill"]=true,["kind"]="enemy",["name"]="conscript_tier_1"},["41436D438139F786"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_drone_flamethrower",["kill"]=false,["name"]="weapon_rack_drone_flamethrower"},["4232EE48E2CFD24E"]={["id"]="enemy/v1/automatons/colony_spawner_base",["kill"]=false,["kind"]="structure",["name"]="colony_spawner_base"},["423FF97D57AB04F5"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/oil_rig",["kill"]=false,["name"]="oil_rig"},["426B3DF007BE9F18"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_backpack_lmg",["kill"]=false,["kind"]="enemy",["name"]="conscript_backpack_lmg"},["43EC60F66E7E046B"]={["id"]="enemy/v1/automatons/chemicals_backpack",["kill"]=false,["kind"]="structure",["name"]="chemicals_backpack"},["44458A2C52B002FB"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/corrupted_v3",["kill"]=true,["kind"]="enemy",["name"]="corrupted_v3"},["44FD108C1BA32019"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_remote_explosives",["kill"]=false,["name"]="weapon_rack_remote_explosives"},["453FE22C634EB30F"]={["display"]="Gatekeeper",["faction"]="illuminate",["id"]="enemy/v1/illuminate/exomech_ranged",["kill"]=true,["kind"]="enemy",["name"]="Gatekeeper"},["46B9E3BE0AE9972E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_plasma_blaster",["kill"]=false,["name"]="weapon_rack_plasma_blaster"},["480445A33039CE5E"]={["id"]="enemy/v1/terminids/embryo_01_cluster_x6",["kill"]=false,["kind"]="structure",["name"]="embryo_01_cluster_x6"},["485C04E03CCC969E"]={["id"]="enemy/v1/automatons/command_bunker_top",["kill"]=false,["kind"]="structure",["name"]="command_bunker_top"},["49674794A165EDA8"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_turret_autocannons",["kill"]=false,["kind"]="enemy",["name"]="tank_turret_autocannons"},["4ABCF54464695EFA"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_seaf_city_civ",["kill"]=false,["name"]="cha_seaf_city_civ"},["4B071633584E4594"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_stun",["kill"]=false,["name"]="drone_stun"},["4C7E4680FF843A1B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_displacement_backpack",["kill"]=false,["name"]="weapon_rack_displacement_backpack"},["4CF9D9B3F6813F52"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_arc_thrower",["kill"]=false,["name"]="weapon_rack_arc_thrower"},["4D1C334D294DFA97"]={["avatar"]=true,["faction"]="helldivers",["id"]="entity/v1/helldivers/avatar_helldiver",["kill"]=false,["name"]="avatar_helldiver"},["4E342031A9D5C4F9"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_turret_wm_cannon",["kill"]=false,["kind"]="enemy",["name"]="illuminate_turret_wm_cannon"},["4E52F730432CDB1E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_energy_weapon_shark",["kill"]=false,["name"]="weapon_rack_energy_weapon_shark"},["4E97FB073BDC7A4B"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_tier_1_captive",["kill"]=true,["kind"]="enemy",["name"]="warrior_tier_1_captive"},["4FB8EB356AC8553E"]={["id"]="enemy/v1/automatons/spawner_factory_conscript_standard",["kill"]=false,["kind"]="structure",["name"]="spawner_factory_conscript_standard"},["5052EC6A928CCF1A"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/ammo_rack",["kill"]=false,["name"]="ammo_rack"},["5158E582FBEB26BD"]={["id"]="enemy/v1/automatons/spawner_factory_conscript_airborne",["kill"]=false,["kind"]="structure",["name"]="spawner_factory_conscript_airborne"},["51A0812E3BCE2D74"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mortar_turret",["kill"]=false,["name"]="mortar_turret"},["51EEA86BF6997E4E"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_tier_1",["kill"]=true,["kind"]="enemy",["name"]="scavenger_tier_1"},["52018DEB9AB6827E"]={["id"]="entity/v1/unresolved/52018DEB9AB6827E",["kill"]=true},["52DCE8A110418742"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_hoverpack_backpack",["kill"]=false,["name"]="weapon_rack_hoverpack_backpack"},["53D8919D7B8ABD67"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_heavycannon",["kill"]=true,["kind"]="enemy",["name"]="tank_heavycannon"},["548136F66F5C9B5C"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_4",["kill"]=false,["name"]="cha_battlefront_seaf_4"},["54E107DACF6929CB"]={["faction"]="automatons",["id"]="enemy/v1/automatons/berserker_iron_fleet",["kill"]=true,["kind"]="enemy",["name"]="berserker_iron_fleet"},["56070F36CFFFA8A8"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/laser_cannon_turret",["kill"]=false,["name"]="laser_cannon_turret"},["57EED0EAC346CD9D"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="soldier_ivory_legion"},["57F27CBD5B71B0CB"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/tutorial_turret",["kill"]=false,["name"]="tutorial_turret"},["58B2B86C11369241"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_mg_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="soldier_mg_ivory_legion"},["5BEEC97F4C7F4AE9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_laser_rifle",["kill"]=false,["name"]="drone_laser_rifle"},["5CA832447445C0BA"]={["faction"]="terminids",["id"]="enemy/v1/terminids/hunter_tier_2",["kill"]=true,["kind"]="enemy",["name"]="hunter_tier_2"},["5CAF553BA7EA1429"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_harpoon_gun",["kill"]=false,["name"]="weapon_rack_harpoon_gun"},["5D142C3A73EBC634"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_turret_rocketlauncher",["kill"]=false,["kind"]="enemy",["name"]="tank_turret_rocketlauncher"},["5F41C4DCABE95421"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_automatic_cannon",["kill"]=false,["name"]="weapon_rack_automatic_cannon"},["5F9AEAC72B738298"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/ballistic_shield_backpack_small",["kill"]=false,["name"]="ballistic_shield_backpack_small"},["6021E22338333D88"]={["faction"]="terminids",["id"]="enemy/v1/terminids/boomer_nurser_mission",["kill"]=true,["kind"]="enemy",["name"]="boomer_nurser_mission"},["604A794EC45BB820"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/jet_champion",["kill"]=true,["kind"]="enemy",["name"]="jet_champion"},["61353DF120F27732"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_jumppack_backpack",["kill"]=false,["name"]="weapon_rack_jumppack_backpack"},["61D99052540F61A3"]={["id"]="enemy/v1/automatons/ammunition_stockpile",["kill"]=false,["kind"]="structure",["name"]="ammunition_stockpile"},["6293CAF0559BACF6"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/sos_beacon-6293caf0559bacf6",["kill"]=false,["name"]="sos_beacon"},["63DF3D07B7424588"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_rocketlauncher",["kill"]=true,["kind"]="enemy",["name"]="tank_rocketlauncher"},["64090088502435DD"]={["faction"]="terminids",["id"]="enemy/v1/terminids/shrieker",["kill"]=true,["kind"]="enemy",["name"]="shrieker"},["64BA5F030B114EC1"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_tier_2",["kill"]=true,["kind"]="enemy",["name"]="conscript_tier_2"},["65489809A8181B96"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_shield",["kill"]=false,["name"]="combat_walker_shield"},["672F7DA17F3BA34A"]={["faction"]="terminids",["id"]="enemy/v1/terminids/impaler_tentacle",["kill"]=false,["kind"]="enemy",["name"]="impaler_tentacle"},["67AC082FF6D142F3"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_laser_pulse_cannon",["kill"]=false,["name"]="weapon_rack_laser_pulse_cannon"},["67DC32DCA4F02D33"]={["display"]="Fleshmob",["faction"]="illuminate",["id"]="enemy/v1/illuminate/meatglue",["kill"]=true,["kind"]="enemy",["name"]="Fleshmob"},["68053EAE33FFA084"]={["id"]="enemy/v1/illuminate/obj_asset_hijack_tech_hub_nexus_machine",["kill"]=false,["kind"]="structure",["name"]="obj_asset_hijack_tech_hub_nexus_machine"},["6B202392F4AB605E"]={["display"]="Spore Charger",["faction"]="terminids",["id"]="enemy/v1/terminids/charger_acid",["kill"]=true,["kind"]="enemy",["name"]="Spore Charger"},["6B22AE8E5F669D4F"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_2",["kill"]=false,["name"]="cha_battlefront_seaf_2"},["6B6E7FE1B931393C"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_darkfluid_backpack",["kill"]=false,["name"]="weapon_rack_darkfluid_backpack"},["6DAB2EADF5D8B692"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="lieutenant_ivory_legion"},["6E499C5C95B019FC"]={["id"]="enemy/v1/automatons/command_bunker",["kill"]=false,["kind"]="structure",["name"]="command_bunker"},["6FB1E73E00A84329"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_medic_2",["kill"]=false,["name"]="cha_battlefront_seaf_medic_2"},["728421351D440EBC"]={["display"]="Spore Burst Warrior",["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_gloom",["kill"]=true,["kind"]="enemy",["name"]="Spore Burst Warrior"},["72A83E49CED6DB3D"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_spitter",["kill"]=true,["kind"]="enemy",["name"]="scavenger_spitter"},["72DB04413D4AB0F0"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_drone_stun",["kill"]=false,["name"]="weapon_rack_drone_stun"},["73B63D637973C7A4"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_minigun",["kill"]=false,["name"]="weapon_rack_minigun"},["74599E56F72F9D7E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/tesla_turret",["kill"]=false,["name"]="tesla_turret"},["746A7F3BEDA32699"]={["faction"]="automatons",["id"]="enemy/v1/automatons/cyborg_elite_rusher",["kill"]=true,["kind"]="enemy",["name"]="cyborg_elite_rusher"},["74E2285C01DA4F71"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_dropship",["kill"]=true,["kind"]="enemy",["name"]="illuminate_dropship"},["75BE82ED8592A6B3"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/shuttle_transport",["kill"]=false,["name"]="shuttle_transport"},["75F7E96AF7DCD303"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf",["kill"]=false,["name"]="cha_battlefront_seaf"},["77C52E494527AA8A"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_hellbomb_backpack",["kill"]=false,["name"]="weapon_rack_hellbomb_backpack"},["78DABC7344E50234"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_leader_2",["kill"]=false,["name"]="cha_battlefront_seaf_leader_2"},["78E1497571012C47"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/corrupted",["kill"]=true,["kind"]="enemy",["name"]="corrupted"},["7956C174E9FAEFE0"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_base",["kill"]=false,["name"]="drone_base"},["79E4B3D2DA5E45E3"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker",["kill"]=false,["name"]="combat_walker"},["7ACB4BD753B71DE0"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_turret_wm_cannon_head_r",["kill"]=false,["kind"]="enemy",["name"]="illuminate_turret_wm_cannon_head_r"},["7B0F8449CA9D2DA0"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/shuttle_dropship",["kill"]=false,["name"]="shuttle_dropship"},["7B2326F6FD9C8069"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_lumberer",["kill"]=false,["name"]="combat_walker_lumberer"},["7B48CACDBACB3881"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_elite",["kill"]=true,["kind"]="enemy",["name"]="conscript_elite"},["7ECE5304F868F6B3"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_base",["kill"]=true,["kind"]="enemy",["name"]="conscript_base"},["7FA006885812A756"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_melee_chainsaw_greatsword",["kill"]=false,["name"]="weapon_rack_melee_chainsaw_greatsword"},["7FF0FD4572F5996F"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/power_generated_gatling_turret",["kill"]=false,["name"]="power_generated_gatling_turret"},["820CC3BAFE962858"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/flamethrower_turret",["kill"]=false,["name"]="flamethrower_turret"},["824B7E0C4C879EB5"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_missle_launcher",["kill"]=false,["name"]="combat_walker_missle_launcher"},["82A87AD8D595B2BA"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_flamer",["kill"]=true,["kind"]="enemy",["name"]="conscript_flamer"},["8365609B35EF6672"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/shuttle_gunship_turret_hmg",["kill"]=false,["name"]="shuttle_gunship_turret_hmg"},["843D18D4B5512B63"]={["faction"]="automatons",["id"]="enemy/v1/automatons/big_walker_turret_cannon",["kill"]=false,["kind"]="enemy",["name"]="big_walker_turret_cannon"},["856E9710E45E760F"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_jump_melee",["kill"]=true,["kind"]="enemy",["name"]="conscript_jump_melee"},["87F46B6D12BB016A"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/target_turret",["kill"]=false,["name"]="target_turret"},["883401AF2A98A5F6"]={["display"]="Predator Hunter",["faction"]="terminids",["id"]="enemy/v1/terminids/hunter_tier_3",["kill"]=true,["kind"]="enemy",["name"]="Predator Hunter"},["888EAAFD58C03C75"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cargo_car",["kill"]=false,["name"]="cargo_car"},["891ADA7D553B69DB"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_sniper_rifle",["kill"]=false,["name"]="weapon_rack_sniper_rifle"},["89CFD784797A7621"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_cover_small_cube",["kill"]=false,["name"]="weapon_rack_cover_small_cube"},["8A9E543022C18092"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_expendable_massive_rocket_launcher",["kill"]=false,["name"]="weapon_rack_expendable_massive_rocket_launcher"},["8DB8B823889324F9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_melee_sledge_hammer",["kill"]=false,["name"]="weapon_rack_melee_sledge_hammer"},["8FB47DD28B398CF7"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_turret_heavycannon",["kill"]=false,["kind"]="enemy",["name"]="tank_turret_heavycannon"},["8FC2784308E9BA99"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_flag",["kill"]=false,["kind"]="enemy",["name"]="lieutenant_flag"},["8FF0A839830A7692"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_base",["kill"]=true,["kind"]="enemy",["name"]="scavenger_base"},["905809A4C28D8A45"]={["display"]="Crusher",["faction"]="illuminate",["id"]="enemy/v1/illuminate/bodyhorror_helmetguy",["kill"]=true,["kind"]="enemy",["name"]="Crusher"},["9076EEED17FCEE35"]={["id"]="entity/v1/unresolved/9076EEED17FCEE35",["kill"]=true},["91EBD77931110AFC"]={["id"]="entity/v1/unresolved/91EBD77931110AFC",["kill"]=true},["94C5114EBA59AA21"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_machinegun",["kill"]=false,["name"]="weapon_rack_machinegun"},["960B48A421A3FAAA"]={["faction"]="terminids",["id"]="enemy/v1/terminids/dragon",["kill"]=true,["kind"]="enemy",["name"]="dragon"},["9647B00CC3A9D36F"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_rpg",["kill"]=true,["kind"]="enemy",["name"]="soldier_rpg"},["965EAE5A51ACDD4A"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/tripod",["kill"]=true,["kind"]="enemy",["name"]="tripod"},["96615499993B1E16"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_support_backpack",["kill"]=false,["name"]="weapon_rack_support_backpack"},["967ED15E0BAE363B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/ballistic_shield_backpack",["kill"]=false,["name"]="ballistic_shield_backpack"},["96BA14C9EBB49CE1"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_base",["kill"]=true,["kind"]="enemy",["name"]="lieutenant_base"},["979E9BC6D48D1FC6"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_flamethrower",["kill"]=false,["name"]="drone_flamethrower"},["98152772A72F7838"]={["id"]="entity/v1/unresolved/98152772A72F7838",["kill"]=true},["99CB7F36F9A951F9"]={["id"]="enemy/v1/automatons/fleet_ship_01",["kill"]=false,["kind"]="structure",["name"]="fleet_ship_01"},["9A8A3AAE287B230C"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_tier_2",["kill"]=true,["kind"]="enemy",["name"]="scavenger_tier_2"},["9B2140378640432E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/frv_supply",["kill"]=false,["name"]="frv_supply"},["9B75217D8312DD67"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/c4_charge",["kill"]=false,["name"]="c4_charge"},["9D8827FED763650E"]={["faction"]="automatons",["id"]="enemy/v1/automatons/cyborg_elite",["kill"]=true,["kind"]="enemy",["name"]="cyborg_elite"},["9DE2C3A3C9A6353E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_shoulder_mounted_camera",["kill"]=false,["name"]="weapon_rack_shoulder_mounted_camera"},["9E2E17F2CCCCAFDD"]={["display"]="Bile Titan",["faction"]="terminids",["id"]="enemy/v1/terminids/strider",["kill"]=true,["kind"]="enemy",["name"]="Bile Titan"},["9E83637BB077E782"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/frv_supply_rack",["kill"]=false,["name"]="frv_supply_rack"},["9EA89CEEA6F8E766"]={["id"]="enemy/v1/terminids/bug_larva_container_backpack",["kill"]=false,["kind"]="structure",["name"]="bug_larva_container_backpack"},["9F57782F00E6ED20"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="conscript_ivory_legion"},["A00331F24DEEF2EE"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_3",["kill"]=false,["name"]="cha_battlefront_seaf_3"},["A05BD1EC67B3AC4C"]={["faction"]="terminids",["id"]="enemy/v1/terminids/charger_tier2",["kill"]=true,["kind"]="enemy",["name"]="charger_tier2"},["A0E691598F32932F"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_laser_guided_missile_launcher",["kill"]=false,["name"]="weapon_rack_laser_guided_missile_launcher"},["A0FF2F9A0CA6992A"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_mg",["kill"]=false,["name"]="drone_mg"},["A1A7B76B29088843"]={["id"]="enemy/v1/automatons/spawner_factory_conscript_phalanx",["kill"]=false,["kind"]="structure",["name"]="spawner_factory_conscript_phalanx"},["A1F37BF2A40FBDE4"]={["display"]="Hive Guard",["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_plus",["kill"]=true,["kind"]="enemy",["name"]="Hive Guard"},["A20683199DFC19E8"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/luring_mine",["kill"]=false,["name"]="luring_mine"},["A35207C6F2150806"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_burrower",["kill"]=true,["kind"]="enemy",["name"]="warrior_burrower"},["A381A11C07D3EB94"]={["display"]="Rupture Spewer",["faction"]="terminids",["id"]="enemy/v1/terminids/boomer_burrower",["kill"]=true,["kind"]="enemy",["name"]="Rupture Spewer"},["A4552F97033392F4"]={["id"]="entity/v1/unresolved/A4552F97033392F4",["kill"]=true},["A4E796F84801B40A"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/directional_energy_shield_backpack",["kill"]=false,["name"]="directional_energy_shield_backpack"},["A6A68D8AF177F3A1"]={["faction"]="automatons",["id"]="enemy/v1/automatons/berserker",["kill"]=true,["kind"]="enemy",["name"]="berserker"},["A6A8273F408D0309"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_jammed_pinata_tutorial",["kill"]=false,["name"]="weapon_rack_jammed_pinata_tutorial"},["A6DCC225E1263606"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_specialist_2",["kill"]=false,["name"]="cha_battlefront_seaf_specialist_2"},["A71AAFD82C6EBC92"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_commander",["kill"]=true,["kind"]="enemy",["name"]="conscript_commander"},["A970CBA66FBEAA11"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/manned_turret_discoverable",["kill"]=false,["name"]="manned_turret_discoverable"},["A98F8B559C7993D8"]={["faction"]="automatons",["id"]="enemy/v1/automatons/emplacement_hmg",["kill"]=false,["kind"]="structure",["name"]="emplacement_hmg"},["A9982969137F3D77"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mine_launcher_gas",["kill"]=false,["name"]="mine_launcher_gas"},["AA28CAF964D05500"]={["id"]="enemy/v1/terminids/bug_fog_generator",["kill"]=false,["kind"]="structure",["name"]="bug_fog_generator"},["AAB438596F5E8FD9"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_predator",["kill"]=true,["kind"]="enemy",["name"]="scavenger_predator"},["ABDB2E2A0479D8CA"]={["faction"]="automatons",["id"]="enemy/v1/automatons/turret_base",["kill"]=false,["kind"]="enemy",["name"]="turret_base"},["AC60E78435098C9D"]={["display"]="Watcher",["faction"]="illuminate",["id"]="enemy/v1/illuminate/observer",["kill"]=true,["kind"]="enemy",["name"]="Watcher"},["ADD299F56916AE1F"]={["id"]="entity/v1/env_super_earth/habs_barrel_fuel",["kill"]=false,["name"]="habs_barrel_fuel"},["AE38F34B101315DD"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/sos_beacon-ae38f34b101315dd",["kill"]=false,["name"]="sos_beacon"},["AE57FCDB49F74E98"]={["id"]="entity/v1/unresolved/AE57FCDB49F74E98",["kill"]=true},["AE63E525853D7044"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier",["kill"]=true,["kind"]="enemy",["name"]="soldier"},["AE8666D603EE51FF"]={["id"]="enemy/v1/terminids/embryo_01_cluster_x6_destroyed",["kill"]=false,["kind"]="structure",["name"]="embryo_01_cluster_x6_destroyed"},["AEAEF7A1851E6C9D"]={["faction"]="automatons",["id"]="enemy/v1/automatons/turret_autocannons",["kill"]=false,["kind"]="enemy",["name"]="turret_autocannons"},["AF04113302F5621D"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/health_pack_rack",["kill"]=false,["name"]="health_pack_rack"},["AF0F9B3A163787A5"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_jump",["kill"]=true,["kind"]="enemy",["name"]="conscript_jump"},["AF8529D541954E88"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_warmachine_bombball",["kill"]=false,["kind"]="enemy",["name"]="illuminate_warmachine_bombball"},["B056F8FC74ABA02D"]={["id"]="entity/v1/unresolved/B056F8FC74ABA02D",["kill"]=true},["B0C9FAF4AF8903F9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/tank_storm",["kill"]=false,["name"]="tank_storm"},["B2053A1838092F8B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mortar_turret_staticfield",["kill"]=false,["name"]="mortar_turret_staticfield"},["B2A6FA1E4284C7E6"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_tier_2_guard",["kill"]=true,["kind"]="enemy",["name"]="warrior_tier_2_guard"},["B3F6EC87073AAFEC"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_medic_backpack",["kill"]=false,["name"]="weapon_rack_medic_backpack"},["B4ED319B39F5457B"]={["id"]="entity/v1/unresolved/B4ED319B39F5457B",["kill"]=true},["B52BEAAE4F85C391"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack",["kill"]=false,["name"]="weapon_rack"},["B56FA3F5510000AB"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/directional_energy_shield",["kill"]=false,["name"]="directional_energy_shield"},["B5DBC0C240C921AD"]={["faction"]="automatons",["id"]="enemy/v1/automatons/berserker_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="berserker_ivory_legion"},["B62620AE2CD89F49"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_railgun",["kill"]=false,["name"]="weapon_rack_railgun"},["B6C391A6638AE660"]={["id"]="enemy/v1/neutral/capital_defense_building",["kill"]=false,["kind"]="structure",["name"]="capital_defense_building"},["B6E76076E5C6FE44"]={["id"]="enemy/v1/neutral/gen_footage_volume",["kill"]=false,["kind"]="structure",["name"]="gen_footage_volume"},["B7791DA91F13488C"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_belt_fed_grenade_launcher",["kill"]=false,["name"]="weapon_rack_belt_fed_grenade_launcher"},["B8580CAC32214FC0"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_turret_base",["kill"]=false,["kind"]="enemy",["name"]="tank_turret_base"},["B92435FBF60F0748"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_mg",["kill"]=true,["kind"]="enemy",["name"]="soldier_mg"},["B940C889D77F8219"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_jetpack",["kill"]=false,["kind"]="enemy",["name"]="lieutenant_jetpack"},["B9BAF571FC8F9959"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_gas_projector",["kill"]=false,["name"]="drone_gas_projector"},["BAF9DBD86B22270A"]={["id"]="enemy/v1/illuminate/mothership",["kill"]=false,["kind"]="structure",["name"]="mothership"},["BB2984B9B83EBFD1"]={["id"]="enemy/v1/illuminate/harvester",["kill"]=false,["kind"]="structure",["name"]="harvester"},["BBD57DF3E5B15ED8"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_chem_gun",["kill"]=false,["name"]="weapon_rack_chem_gun"},["BC242702FB46B7E7"]={["faction"]="automatons",["id"]="enemy/v1/automatons/siege_engine",["kill"]=true,["kind"]="enemy",["name"]="siege_engine"},["BCFC57848F206106"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_leader",["kill"]=false,["name"]="cha_battlefront_seaf_leader"},["BE39E313A1E46BB9"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_tier_1",["kill"]=true,["kind"]="enemy",["name"]="warrior_tier_1"},["BE743B2FAA3A6E26"]={["faction"]="automatons",["id"]="enemy/v1/automatons/cha_soldier_cha_soldier_jumppack",["kill"]=true,["kind"]="enemy",["name"]="cha_soldier.cha_soldier_jumppack"},["BF32E12923A9A252"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mine_launcher_incendiary",["kill"]=false,["name"]="mine_launcher_incendiary"},["BF908A82B8E787AC"]={["id"]="enemy/v1/terminids/tcs_support_damageable",["kill"]=false,["kind"]="structure",["name"]="tcs_support_damageable"},["BFB5C88D557595D8"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_specialist",["kill"]=false,["name"]="cha_battlefront_seaf_specialist"},["C0DF2A134BD15AD5"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/shield_forcefield_outcast",["kill"]=false,["kind"]="enemy",["name"]="shield_forcefield_outcast"},["C18C1301580FA0C4"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_spire_sterilizer",["kill"]=false,["name"]="weapon_rack_spire_sterilizer"},["C2B9EB21B06F8378"]={["faction"]="automatons",["id"]="enemy/v1/automatons/lieutenant_flag_ivory_legion",["kill"]=false,["kind"]="enemy",["name"]="lieutenant_flag_ivory_legion"},["C2D449ECF7FACAB1"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_obsidian",["kill"]=false,["name"]="combat_walker_obsidian"},["C2E31F9E773D3295"]={["id"]="entity/v1/markers/marker_enemy_target",["kill"]=false,["name"]="marker_enemy_target"},["C3D9B291BD97B935"]={["id"]="enemy/v1/terminids/tcs_support_damageable_02",["kill"]=false,["kind"]="structure",["name"]="tcs_support_damageable_02"},["C47287D738BE91C3"]={["faction"]="super_earth",["id"]="entity/v1/super_earth/cha_battlefront_seaf_medic_3",["kill"]=false,["name"]="cha_battlefront_seaf_medic_3"},["C4FEEC77882AE03E"]={["id"]="enemy/v1/terminids/blocking_chunk",["kill"]=false,["kind"]="structure",["name"]="blocking_chunk"},["C57F85252B7D853B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_faf_missile_launcher",["kill"]=false,["name"]="weapon_rack_faf_missile_launcher"},["C626D2BB495A202D"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_iron_fleet",["kill"]=true,["kind"]="enemy",["name"]="soldier_iron_fleet"},["C6449FFD9EA3779C"]={["faction"]="automatons",["id"]="enemy/v1/automatons/tank_autocannons",["kill"]=true,["kind"]="enemy",["name"]="tank_autocannons"},["C6A87C428FD3C7A3"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/hellbomb",["kill"]=false,["name"]="hellbomb"},["C734373E4B3E1DF7"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/helldiver_dummy",["kill"]=false,["name"]="helldiver_dummy"},["C87555EED1E9F092"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_expendable_machinegun",["kill"]=false,["name"]="weapon_rack_expendable_machinegun"},["C9BCCCB0A54A82A4"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_rpg_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="soldier_rpg_ivory_legion"},["CA4F3FC268F449D5"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_heavy_flamethrower",["kill"]=false,["name"]="weapon_rack_heavy_flamethrower"},["CA6E81E2B3E22B18"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_air_burst_rocket_launcher",["kill"]=false,["name"]="weapon_rack_air_burst_rocket_launcher"},["CBB1BA3366009C3A"]={["faction"]="automatons",["id"]="enemy/v1/automatons/cyborg_elite_rusher_female",["kill"]=true,["kind"]="enemy",["name"]="cyborg_elite_rusher_female"},["CC188F0C80505C6C"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/bodyhorror_bladed",["kill"]=true,["kind"]="enemy",["name"]="bodyhorror_bladed"},["CC21C7FFD3EBEFB9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/frv",["kill"]=false,["name"]="frv"},["CC7022FDD172089B"]={["faction"]="terminids",["id"]="enemy/v1/terminids/boomer_nurser",["kill"]=true,["kind"]="enemy",["name"]="boomer_nurser"},["CCAE5264ACD591B7"]={["faction"]="terminids",["id"]="enemy/v1/terminids/boomer_tier_2",["kill"]=true,["kind"]="enemy",["name"]="boomer_tier_2"},["CD28A27A79BE53D5"]={["faction"]="automatons",["id"]="enemy/v1/automatons/turret_command_bunker_hmg",["kill"]=false,["kind"]="enemy",["name"]="turret_command_bunker_hmg"},["D00A26BA08786344"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_carry_data",["kill"]=false,["name"]="weapon_rack_carry_data"},["D1E990BAF22D5A52"]={["id"]="entity/v1/unresolved/D1E990BAF22D5A52",["kill"]=true},["D336BA1CAD16769F"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/lav_autocannon",["kill"]=false,["name"]="lav_autocannon"},["D357DEE3CC202BD3"]={["id"]="entity/v1/env_super_earth/gate_02",["kill"]=false,["name"]="gate_02"},["D37E8D120D2836E3"]={["faction"]="automatons",["id"]="enemy/v1/automatons/spawner",["kill"]=true,["kind"]="enemy",["name"]="spawner"},["D465D9C7F77A07CB"]={["faction"]="terminids",["id"]="enemy/v1/terminids/hive_lord",["kill"]=true,["kind"]="enemy",["name"]="hive_lord"},["D522FD4748D443A5"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_big",["kill"]=true,["kind"]="enemy",["name"]="warrior_big"},["D5792F6856B06BA4"]={["faction"]="automatons",["id"]="enemy/v1/automatons/berserker_jumppack",["kill"]=true,["kind"]="enemy",["name"]="berserker_jumppack"},["D63FCBFF0851B7AF"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/tripod_tier_2",["kill"]=true,["kind"]="enemy",["name"]="tripod_tier_2"},["D84FFC32A6E640A8"]={["id"]="enemy/v1/automatons/landed_dropship",["kill"]=false,["kind"]="structure",["name"]="landed_dropship"},["D8CBC4A807A6D035"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_melee",["kill"]=true,["kind"]="enemy",["name"]="conscript_melee"},["D8E278355CF29EF4"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_drone_gas_projector",["kill"]=false,["name"]="weapon_rack_drone_gas_projector"},["D9511E9F6BD62E3F"]={["faction"]="terminids",["id"]="enemy/v1/terminids/hunter_base",["kill"]=true,["kind"]="enemy",["name"]="hunter_base"},["DA40BB347C7447F2"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_guy_staff",["kill"]=true,["kind"]="enemy",["name"]="illuminate_guy_staff"},["DAC7D53FE0749F5F"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/hexagon_shield",["kill"]=false,["kind"]="enemy",["name"]="hexagon_shield"},["DB90077E76FAA025"]={["display"]="Dropship",["faction"]="automatons",["id"]="enemy/v1/automatons/dropship",["kill"]=true,["kind"]="enemy",["name"]="Dropship"},["DB964631BE1CF501"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_gloom",["kill"]=true,["kind"]="enemy",["name"]="scavenger_gloom"},["DC0B7C25253A8255"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/helldiver_dummy_shouting",["kill"]=false,["name"]="helldiver_dummy_shouting"},["DC901B71A3A73B9A"]={["id"]="enemy/v1/terminids/spore_lung",["kill"]=false,["kind"]="structure",["name"]="spore_lung"},["DCF8E74212FBEE3B"]={["display"]="Impaler",["faction"]="terminids",["id"]="enemy/v1/terminids/impaler",["kill"]=false,["kind"]="enemy",["name"]="Impaler"},["DDDB2910FF2B24E9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mini_missile_silo",["kill"]=false,["name"]="mini_missile_silo"},["DDEE9646723E09D3"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_recoilless_rifle",["kill"]=false,["name"]="weapon_rack_recoilless_rifle"},["DE18775FA447A9BF"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_mini_missile_silo",["kill"]=false,["name"]="weapon_rack_mini_missile_silo"},["DE6F09BC8EAEBE27"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_drone_laser_rifle",["kill"]=false,["name"]="weapon_rack_drone_laser_rifle"},["DF3C4F91E298BFA4"]={["id"]="enemy/v1/terminids/central_core_drill_01",["kill"]=false,["kind"]="structure",["name"]="central_core_drill_01"},["DF51FE8D62F294BE"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_flak_cannon",["kill"]=false,["name"]="combat_walker_flak_cannon"},["DFBACBD977A948DC"]={["faction"]="terminids",["id"]="enemy/v1/terminids/scavenger_tier_1_captive",["kill"]=true,["kind"]="enemy",["name"]="scavenger_tier_1_captive"},["DFBB9A0D8FA27D85"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_missile",["kill"]=false,["name"]="eagle_missile"},["E02E6BD34B606A85"]={["id"]="enemy/v1/terminids/bug_fog_generator_large",["kill"]=false,["kind"]="structure",["name"]="bug_fog_generator_large"},["E0353177F1329573"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_shotgun_ivory_legion",["kill"]=true,["kind"]="enemy",["name"]="soldier_shotgun_ivory_legion"},["E2E62FDD39407FE3"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_jumppack",["kill"]=false,["kind"]="enemy",["name"]="conscript_jumppack"},["E2E6E77DCC99A1CB"]={["id"]="enemy/v1/automatons/grinder",["kill"]=false,["kind"]="structure",["name"]="grinder"},["E44B691DC039A505"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/eagle_bomb",["kill"]=false,["name"]="eagle_bomb"},["E44EC9F9B3FE1D2A"]={["id"]="entity/v1/unresolved/E44EC9F9B3FE1D2A",["kill"]=true},["E5F64DCC3BFE9DD1"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_autocannon_left",["kill"]=false,["name"]="combat_walker_autocannon_left"},["E683D2CA5618D74A"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_ivory_legion_tier_2",["kill"]=true,["kind"]="enemy",["name"]="conscript_ivory_legion_tier_2"},["E86BAA795FA4E457"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_drone_assault_rifle",["kill"]=false,["name"]="weapon_rack_drone_assault_rifle"},["E8F19A0AA958E46D"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/beamer_champion",["kill"]=true,["kind"]="enemy",["name"]="beamer_champion"},["E90F771A36FB441E"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_flamethrower",["kill"]=false,["name"]="weapon_rack_flamethrower"},["E9CD1D0D118886AF"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/frv_superearth",["kill"]=false,["name"]="frv_superearth"},["EA534432474985A0"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_jammed_pinata",["kill"]=false,["name"]="weapon_rack_jammed_pinata"},["EACEE39FA017B495"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_base",["kill"]=true,["kind"]="enemy",["name"]="warrior_base"},["EB95609DCBAD53FE"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_melee_flag",["kill"]=false,["name"]="weapon_rack_melee_flag"},["ED13DDC480EC6910"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/energy_shield",["kill"]=false,["name"]="energy_shield"},["EE4C107B941AB7F4"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mine_shark",["kill"]=false,["name"]="mine_shark"},["EF04CB84D097A497"]={["display"]="Spore Burst Bile Titan",["faction"]="terminids",["id"]="enemy/v1/terminids/strider_gloom",["kill"]=true,["kind"]="enemy",["name"]="Spore Burst Bile Titan"},["EF570293245A17C2"]={["faction"]="automatons",["id"]="enemy/v1/automatons/assault_walker",["kill"]=true,["kind"]="enemy",["name"]="assault_walker"},["EF85D6CF58E31D70"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/gatling_turret",["kill"]=false,["name"]="gatling_turret"},["F00C349422E8E320"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/mine_launcher",["kill"]=false,["name"]="mine_launcher"},["F0B26FA9258128D3"]={["faction"]="terminids",["id"]="enemy/v1/terminids/shrieker_gloom",["kill"]=true,["kind"]="enemy",["name"]="shrieker_gloom"},["F0B98FB953B13960"]={["id"]="enemy/v1/automatons/spawner_factory_conscript_base",["kill"]=false,["kind"]="structure",["name"]="spawner_factory_conscript_base"},["F1610AC48CDC5240"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_guy_staff_fake",["kill"]=true,["kind"]="enemy",["name"]="illuminate_guy_staff_fake"},["F196069E7E14C497"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_turret_wm_cannon_head_l",["kill"]=false,["kind"]="enemy",["name"]="illuminate_turret_wm_cannon_head_l"},["F22D027B37BEF107"]={["faction"]="illuminate",["id"]="enemy/v1/illuminate/illuminate_war_machine",["kill"]=true,["kind"]="enemy",["name"]="illuminate_war_machine"},["F540CA9D9D4A422E"]={["display"]="Stalker",["faction"]="terminids",["id"]="enemy/v1/terminids/stalker",["kill"]=true,["kind"]="enemy",["name"]="Stalker"},["F5C67AED5CB5ACA0"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/ballistic_shield_backpack_mk2",["kill"]=false,["name"]="ballistic_shield_backpack_mk2"},["F66D0BAD8693779A"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_rpg_assassinate",["kill"]=true,["kind"]="enemy",["name"]="soldier_rpg_assassinate"},["F79CD8BB654397DF"]={["faction"]="terminids",["id"]="enemy/v1/terminids/warrior_big_tier2",["kill"]=true,["kind"]="enemy",["name"]="warrior_big_tier2"},["F8131632AA867107"]={["faction"]="automatons",["id"]="enemy/v1/automatons/walker_scout",["kill"]=true,["kind"]="enemy",["name"]="walker_scout"},["F88D61A8FE1E0766"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_energy_shield",["kill"]=false,["name"]="weapon_rack_energy_shield"},["F8B5A81A86D5D4EB"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_mg_assassinate",["kill"]=true,["kind"]="enemy",["name"]="soldier_mg_assassinate"},["F96257FCAE258CAA"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_shield",["kill"]=false,["kind"]="enemy",["name"]="soldier_shield"},["F9D5219640D65EF9"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/drone_assault_rifle",["kill"]=false,["name"]="drone_assault_rifle"},["FB9937035D652C43"]={["faction"]="automatons",["id"]="enemy/v1/automatons/conscript_scout_walker_rider",["kill"]=true,["kind"]="enemy",["name"]="conscript_scout_walker_rider"},["FC8DEC78BE8AB47D"]={["id"]="entity/v1/unresolved/FC8DEC78BE8AB47D",["kill"]=true},["FD5247653C897803"]={["id"]="entity/v1/unresolved/FD5247653C897803",["kill"]=true},["FDE262593307CA2F"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/weapon_rack_laser_cannon",["kill"]=false,["name"]="weapon_rack_laser_cannon"},["FDFADE29AE5FE1D0"]={["id"]="enemy/v1/illuminate/canister",["kill"]=false,["kind"]="structure",["name"]="canister"},["FEB484EE972469F7"]={["faction"]="automatons",["id"]="enemy/v1/automatons/soldier_shield_ivory_legion",["kill"]=false,["kind"]="enemy",["name"]="soldier_shield_ivory_legion"},["FF5CC825B9571052"]={["faction"]="automatons",["id"]="enemy/v1/automatons/turret_mortar",["kill"]=false,["kind"]="enemy",["name"]="turret_mortar"},["FF9878576A4C543B"]={["faction"]="helldivers",["id"]="entity/v1/helldivers/combat_walker_autocannon_right",["kill"]=false,["name"]="combat_walker_autocannon_right"}},["source"]={["build"]="F5FEE03DCFDB",["entitiesSha256"]="21377252B81FDBC670EBA1E59A8AB64B170323DF208F175E708992E4C1FB515E",["killScoreOffset"]=48},["sources"]={["006E44327BB953FE"]={["kind"]="weapon",["name"]="GL-15 Evictor"},["0080869506299773"]={["kind"]="throwable",["name"]="G-23 Stun"},["02EECD0B1FA49630"]={["kind"]="weapon",["name"]="GL-21 Grenade Launcher"},["03E67A19B07C6523"]={["kind"]="weapon",["name"]="R-63 Diligence"},["03F31CAF3A7D8F4E"]={["kind"]="throwable",["name"]="G-142 Pyrotech"},["0416984F4922757B"]={["kind"]="throwable",["name"]="G-4 Gas"},["04653AB33F3FFB44"]={["kind"]="throwable",["name"]="G-10 Incendiary"},["05D8D8C073B9D502"]={["kind"]="weapon",["name"]="SG-8P Punisher Plasma"},["05E4E5C2DB6E44A2"]={["kind"]="weapon",["name"]="P-2 Peacemaker"},["05F3C83A91075766"]={["kind"]="stratagem",["name"]="Orbital Gas Strike"},["0736BEE2D6328726"]={["kind"]="weapon",["name"]="B/FLAM-80 Cremator"},["075B19B068FB1045"]={["kind"]="throwable",["name"]="G-7 Pineapple"},["076DD5D4F4360204"]={["kind"]="weapon",["name"]="ARC-12 Blitzer"},["0807AEA5217E4767"]={["kind"]="weapon",["name"]="SMG-72 Pummeler"},["085C1EDB038EC24E"]={["kind"]="weapon",["name"]="MG-206 Heavy Machine Gun"},["0A60397B7409995E"]={["kind"]="stratagem",["name"]="StA-X3 W.A.S.P. Launcher"},["0AC9CDDBE8C64851"]={["kind"]="stratagem",["name"]="B/MD C4 Pack"},["0B882808C6F498E8"]={["kind"]="weapon",["name"]="P-35 Re-Educator"},["0C8257D1C0255593"]={["kind"]="stratagem",["name"]="E/GL-21 Grenadier Battlement"},["0DC7A18342B62BEC"]={["kind"]="stratagem",["name"]="EAT-17 Expendable Anti-Tank"},["0E977C49DB7604F9"]={["kind"]="stratagem",["name"]="E/MG-101 HMG Emplacement"},["0F83639AB8C86165"]={["kind"]="weapon",["name"]="R-2 Amendment"},["0FD8B759412815DD"]={["kind"]="stratagem",["name"]="MG-206 Heavy Machine Gun"},["11C27D3BABB38956"]={["kind"]="weapon",["name"]="MG-43 Machine Gun"},["14368DC8784220B0"]={["kind"]="throwable",["name"]="TED-63 Dynamite"},["14D5D4506056C7A4"]={["kind"]="weapon",["name"]="P-33 Missile Pistol"},["186EA95DE7306B1A"]={["kind"]="weapon",["name"]="SMG-203 Gallant"},["1980D92B619FF5FE"]={["kind"]="weapon",["name"]="LAS-98 Laser Cannon"},["1A437158E1B8D2A1"]={["kind"]="weapon",["name"]="P-113 Verdict"},["1ABBFF60D26BA391"]={["kind"]="weapon",["name"]="R/40-K Hot-Shot Marksman Rifle"},["1B3BCADABC7EF8D6"]={["kind"]="stratagem",["name"]="Eagle Smoke Strike"},["1B9AC59697006337"]={["kind"]="throwable",["name"]="G/SH-39 Shield"},["20225DEE487C9F5F"]={["kind"]="stratagem",["name"]="GL-21 Grenade Launcher"},["20AAFC3A504D2E5F"]={["kind"]="stratagem",["name"]="EAT-700 Expendable Napalm"},["2152D5147B0AC418"]={["kind"]="weapon",["name"]="MG-206 Heavy Machine Gun"},["23A60681DD4383EC"]={["kind"]="stratagem",["name"]="Eagle Strafing Run"},["25A2FD037B6ED25C"]={["kind"]="stratagem",["name"]="MD-17 Anti-Tank Mines"},["25AA2FD4643CF4EE"]={["kind"]="weapon",["name"]="FAF-14 Spear"},["26E40437EA275296"]={["kind"]="weapon",["name"]="RL-77 Airburst Rocket Launcher"},["27BB558C893383CC"]={["kind"]="stratagem",["name"]="Eagle Napalm Airstrike"},["27EE1ED8F6FB6356"]={["kind"]="weapon",["name"]="LAS-5 Scythe"},["295BEB26DC4F8FF1"]={["kind"]="weapon",["name"]="LAS-17 Double-Edge Sickle"},["299C0D3DFD2F0994"]={["kind"]="stratagem",["name"]="A/GM-17 Gas Mortar Sentry"},["2B11C9E4980EC479"]={["kind"]="stratagem",["name"]="E/AT-12 Anti-Tank Emplacement"},["2B28E17FFED05F7C"]={["kind"]="weapon",["name"]="SG-22 Bushwhacker"},["2D398D1EC35E0838"]={["kind"]="throwable",["name"]="G-50 Seeker"},["2D3BD00B1ED411B1"]={["kind"]="stratagem",["name"]="Orbital 120mm HE Barrage"},["2E9D0BDC48B09E60"]={["kind"]="weapon",["name"]="RS-422 Railgun"},["2EA01CB1676ACA29"]={["kind"]="stratagem",["name"]="Eagle Airstrike"},["2F257B91037AC421"]={["kind"]="stratagem",["name"]="Orbital Gatling Barrage"},["2F67BF9C4F560C02"]={["kind"]="stratagem",["name"]="GL-52 De-Escalator"},["30061F91AF477F5E"]={["kind"]="weapon",["name"]="PLAS-39 Accelerator Rifle"},["31C4DD88C1450282"]={["kind"]="stratagem",["name"]="M-105 Stalwart"},["3575AABC5F1F9326"]={["kind"]="weapon",["name"]="P-19 Redeemer"},["35A61296619CC47E"]={["kind"]="weapon",["name"]="LAS-99 Quasar Cannon"},["37079568DC86E9C6"]={["kind"]="stratagem",["name"]="A/MLS-4X Rocket Sentry"},["37CDE43876BA26BB"]={["kind"]="stratagem",["name"]="A/MG-43 Machine Gun Sentry"},["3828E2051AA9E897"]={["kind"]="weapon",["name"]="S-11 Speargun"},["397792815583DA29"]={["kind"]="stratagem",["name"]="Eagle 110mm Rocket Pods"},["39AB99895147A3BF"]={["kind"]="weapon",["name"]="FLAM-40 Flamethrower"},["3C86E871923F3970"]={["kind"]="weapon",["name"]="LAS-13 Trident"},["3F92BA65EF65CCA9"]={["kind"]="weapon",["name"]="P-72 Crisper"},["3FA94F58F596BC0B"]={["kind"]="throwable",["name"]="G-109 Urchin"},["416D053372C4E433"]={["kind"]="weapon",["name"]="LAS-58 Talon"},["41EAC4A03987FAA0"]={["kind"]="weapon",["name"]="SG-8 Punisher"},["43A58CB89CFA197C"]={["kind"]="weapon",["name"]="M-1000 Maxigun"},["43CB1033961A2276"]={["kind"]="weapon",["name"]="AR-23P Liberator Penetrator"},["46183B50961D1328"]={["kind"]="weapon",["name"]="SG-225 Breaker"},["46333FC9E3D4BD34"]={["kind"]="throwable",["name"]="G-48 Giga Grenade"},["46B9E3BE0AE9972E"]={["kind"]="stratagem",["name"]="PLAS-45 Epoch"},["4BA41B6F9F405CC2"]={["kind"]="weapon",["name"]="StA-11 SMG"},["4C786785C79D44E7"]={["kind"]="weapon",["name"]="R-63CS Diligence Counter Sniper"},["4CE9EAB785A79B7B"]={["kind"]="throwable",["name"]="G-6 Frag"},["4CF9D9B3F6813F52"]={["kind"]="stratagem",["name"]="ARC-3 Arc Thrower"},["4D58C77087B774C5"]={["kind"]="weapon",["name"]="M6C/SOCOM Pistol"},["4DBD74F49C8FFC13"]={["kind"]="weapon",["name"]="MA5C Assault Rifle"},["4E310B1FE4C52B52"]={["kind"]="weapon",["name"]="SG-20 Halt"},["4E4A613EB9BF5C24"]={["kind"]="weapon",["name"]="SMG-37 Defender"},["4E52F730432CDB1E"]={["kind"]="stratagem",["name"]="40-K Meltagun"},["4F749E2EE26F532D"]={["kind"]="weapon",["name"]="SG-8S Slugger"},["4FB0F8C02F55C82B"]={["kind"]="weapon",["name"]="FLAM-66 Torcher"},["51A0812E3BCE2D74"]={["kind"]="stratagem",["name"]="A/M-12 Mortar Sentry"},["52071F49263415E4"]={["kind"]="weapon",["name"]="SG-88 Break-Action Shotgun"},["52CDBFBACA3CB397"]={["kind"]="weapon",["name"]="CQC-30 Stun Baton"},["52E4334E6A128CAF"]={["kind"]="weapon",["name"]="GP-31 Grenade Pistol"},["54D86057F5DACFB9"]={["kind"]="stratagem",["name"]="A/AC-8 Autocannon Sentry"},["55F3747B8C27AEF6"]={["kind"]="stratagem",["name"]="Orbital EMS Strike"},["56070F36CFFFA8A8"]={["kind"]="weapon",["name"]="LAS-98 Laser Cannon"},["587878FB76F4B9B1"]={["kind"]="weapon",["name"]="MG-43 Machine Gun"},["5990123D142B16CB"]={["kind"]="weapon",["name"]="MLS-4X Commando"},["5C14F27759DD3BE0"]={["kind"]="throwable",["name"]="G-8 Immolation"},["5C54E81A4AAA31FC"]={["kind"]="weapon",["name"]="EAT-17 Expendable Anti-Tank"},["5CAF553BA7EA1429"]={["kind"]="stratagem",["name"]="S-11 Speargun"},["5DE8FD02A05B4B0A"]={["kind"]="throwable",["name"]="G-3 Smoke"},["5EBAEA70C0D060B9"]={["kind"]="weapon",["name"]="SG-225SP Breaker Spray&Pray"},["5F3EC9BDA2BD8553"]={["kind"]="weapon",["name"]="CQC-20 Breaching Hammer"},["5F41C4DCABE95421"]={["kind"]="stratagem",["name"]="AC-8 Autocannon"},["5FECAB819F96A3E8"]={["kind"]="weapon",["name"]="BR-14 Adjudicator"},["67AC082FF6D142F3"]={["kind"]="stratagem",["name"]="LAS-99 Quasar Cannon"},["6B11FC757618C57E"]={["kind"]="throwable",["name"]="G-12 High Explosive"},["6CFCC7F8801A0266"]={["kind"]="weapon",["name"]="40-K Meltagun"},["708EA298C82093D0"]={["kind"]="weapon",["name"]="AR-59 Suppressor"},["72170A55A1F37FF1"]={["kind"]="weapon",["name"]="DBS-2 Double Freedom"},["73B63D637973C7A4"]={["kind"]="stratagem",["name"]="M-1000 Maxigun"},["74599E56F72F9D7E"]={["kind"]="stratagem",["name"]="A/ARC-3 Tesla Tower"},["75816077C139C850"]={["kind"]="weapon",["name"]="CQC-5 Combat Hatchet"},["75B131DC1DDC02D5"]={["kind"]="stratagem",["name"]="Orbital Airburst Strike"},["7617642765AC38C7"]={["kind"]="weapon",["name"]="EAT-411 Leveller"},["7686544F539BB9B7"]={["kind"]="throwable",["name"]="G-16 Impact"},["78A8185F63A70795"]={["kind"]="weapon",["name"]="B/FLAM-80 Cremator"},["792D5D2A340FD6E6"]={["kind"]="weapon",["name"]="CQC-42 Machete"},["7B06196E90154C88"]={["kind"]="weapon",["name"]="LAS-7 Dagger"},["7B75E5132FFD4CA6"]={["kind"]="weapon",["name"]="R-2124 Constitution"},["7E1F76163C667E4B"]={["kind"]="weapon",["name"]="CQC-73 Entrenchment Tool"},["7E3145A5BAA4B948"]={["kind"]="weapon",["name"]="LAS-22 Shear"},["7FA006885812A756"]={["kind"]="stratagem",["name"]="CQC-9 Defoliation Tool"},["80932FA0ED6901D3"]={["kind"]="weapon",["name"]="EAT-17 Expendable Anti-Tank"},["80F1A156D9FA1E36"]={["kind"]="weapon",["name"]="JAR-5 Dominator"},["820CC3BAFE962858"]={["kind"]="stratagem",["name"]="A/FLAM-40 Flame Sentry"},["84354339522C932D"]={["kind"]="weapon",["name"]="AR-2 Coyote"},["8645F167B3C813A2"]={["kind"]="weapon",["name"]="LAS-16 Sickle"},["88C2D09AD85A7C9F"]={["kind"]="weapon",["name"]="GL-28 Belt-Fed Grenade Launcher"},["88F61AFFF48AC8A4"]={["kind"]="weapon",["name"]="TX-41 Sterilizer"},["891ADA7D553B69DB"]={["kind"]="stratagem",["name"]="APW-1 Anti-Materiel Rifle"},["89C5493E08CA4207"]={["kind"]="weapon",["name"]="APW-1 Anti-Materiel Rifle"},["8A307BD1811A5FE9"]={["kind"]="weapon",["name"]="SMG/FLAM-34 Stoker"},["8A9E543022C18092"]={["kind"]="stratagem",["name"]="EAT-411 Leveller"},["8D3D52A3B2F19402"]={["kind"]="weapon",["name"]="P-4 Senator"},["8DB8B823889324F9"]={["kind"]="stratagem",["name"]="CQC-20 Breaching Hammer"},["8E325C933E55BF62"]={["kind"]="throwable",["name"]="G-60 Anti-Tank Seeker"},["90DDC374F4E3D756"]={["kind"]="weapon",["name"]="M90A Shotgun"},["94BD931B5FB4EE95"]={["kind"]="weapon",["name"]="SMG-32 Reprimand"},["94C5114EBA59AA21"]={["kind"]="stratagem",["name"]="MG-43 Machine Gun"},["9571CA51F0DAF35B"]={["kind"]="weapon",["name"]="MP-98 Knight"},["968211C0033DCE64"]={["kind"]="weapon",["name"]="AR-23 Liberator"},["96DE9CD50F7306E6"]={["kind"]="weapon",["name"]="ARC-3 Arc Thrower"},["9B75217D8312DD67"]={["kind"]="weapon",["name"]="B/MD C4 Pack"},["9D4F7CB4EB34515D"]={["kind"]="stratagem",["name"]="Eagle Cluster Bomb"},["9EB160830321BFD6"]={["kind"]="weapon",["name"]="GP-20 Ultimatum"},["9F80D67A12A7E40F"]={["kind"]="weapon",["name"]="GR-8 Recoilless Rifle"},["A0E691598F32932F"]={["kind"]="stratagem",["name"]="MLS-4X Commando"},["A16AB4FF66AE6970"]={["kind"]="stratagem",["name"]="Orbital Napalm Barrage"},["A20683199DFC19E8"]={["kind"]="throwable",["name"]="TM-1 Lure Mine"},["A6A735ACCB4A327F"]={["kind"]="weapon",["name"]="M-105 Stalwart"},["A7EE1EBF58FCDF1F"]={["kind"]="weapon",["name"]="AR-23A Liberator Carbine"},["A8A91EB54892B6B2"]={["kind"]="weapon",["name"]="AR-11 Arbitrator"},["A8CFFB316F0B5C5F"]={["kind"]="weapon",["name"]="AC-8 Autocannon"},["A955C4EA6F6D4203"]={["kind"]="weapon",["name"]="AR/GL-21 One-Two"},["A9982969137F3D77"]={["kind"]="stratagem",["name"]="MD-8 Gas Mines"},["AA69A60D74A3EC54"]={["kind"]="weapon",["name"]="PLAS-15 Loyalist"},["AC129AA2DB5EABC9"]={["kind"]="stratagem",["name"]="Orbital Railcannon Strike"},["B0F1B354BA1D38D8"]={["kind"]="weapon",["name"]="CQC-1 One True Flag"},["B16C9D490AA59B77"]={["kind"]="weapon",["name"]="MGX-42 Bullet Storm"},["B2053A1838092F8B"]={["kind"]="stratagem",["name"]="A/M-23 EMS Mortar Sentry"},["B2B5E0D185605F9E"]={["kind"]="weapon",["name"]="EAT-700 Expendable Napalm"},["B43235DBD493750C"]={["kind"]="weapon",["name"]="M-105 Stalwart"},["B62620AE2CD89F49"]={["kind"]="stratagem",["name"]="RS-422 Railgun"},["B6AFF2195568767F"]={["kind"]="weapon",["name"]="R-36 Eruptor"},["B7791DA91F13488C"]={["kind"]="stratagem",["name"]="GL-28 Belt-Fed Grenade Launcher"},["B9606C5AAB32C3C2"]={["kind"]="weapon",["name"]="M-105 Stalwart"},["BBD57DF3E5B15ED8"]={["kind"]="stratagem",["name"]="TX-41 Sterilizer"},["BC29613666DF696B"]={["kind"]="weapon",["name"]="AR-32 Pacifier"},["BE70EE0D8D44028E"]={["kind"]="weapon",["name"]="M7S SMG"},["BF32E12923A9A252"]={["kind"]="stratagem",["name"]="MD-I4 Incendiary Mines"},["BF4CFD2AEABFB5A4"]={["kind"]="weapon",["name"]="CQC-9 Defoliation Tool"},["C12A34F375BD5A87"]={["kind"]="weapon",["name"]="SG-225IE Breaker Incendiary"},["C57F85252B7D853B"]={["kind"]="stratagem",["name"]="FAF-14 Spear"},["C5C05FCB5747C799"]={["kind"]="throwable",["name"]="G-123 Thermite"},["C780BCD79547DA0F"]={["kind"]="weapon",["name"]="P-69 Veto"},["C85F576D5E086147"]={["kind"]="weapon",["name"]="LAS-12 Sai"},["C87555EED1E9F092"]={["kind"]="stratagem",["name"]="MGX-42 Bullet Storm"},["C897C0D84448AB2C"]={["kind"]="stratagem",["name"]="Orbital Precision Strike"},["CA4F3FC268F449D5"]={["kind"]="stratagem",["name"]="B/FLAM-80 Cremator"},["CA6E81E2B3E22B18"]={["kind"]="stratagem",["name"]="RL-77 Airburst Rocket Launcher"},["CB7F154719F331EC"]={["kind"]="stratagem",["name"]="Orbital Walking Barrage"},["CC786F6491FE7E65"]={["kind"]="weapon",["name"]="StA-X3 W.A.S.P. Launcher"},["CD00BDC1149C2928"]={["kind"]="weapon",["name"]="MG-206 Heavy Machine Gun"},["CDF28BE026BB7D84"]={["kind"]="weapon",["name"]="StA-52 Assault Rifle"},["CE063AA33D95A812"]={["kind"]="weapon",["name"]="AR-61 Tenderizer"},["CF5F176E0E322BE1"]={["kind"]="weapon",["name"]="AR-23C Liberator Concussive"},["CF8934FF6567A42D"]={["kind"]="weapon",["name"]="P-92 Warrant"},["D323DE60855898AC"]={["kind"]="weapon",["name"]="SG-451 Cookout"},["D53EE03481AE73FD"]={["kind"]="weapon",["name"]="M-105 Stalwart"},["D54B9505C0F72873"]={["kind"]="weapon",["name"]="LAS-98 Laser Cannon"},["D6B1FB05B9109353"]={["kind"]="weapon",["name"]="P-11 Stim Pistol"},["DA76A06325E692C9"]={["kind"]="stratagem",["name"]="Orbital Smoke Strike"},["DAB81B0D80B511C7"]={["kind"]="throwable",["name"]="G-89 Smokescreen"},["DB922A7AFC42894B"]={["kind"]="throwable",["name"]="G-31 Arc"},["DBB286AD7ED9DF96"]={["kind"]="stratagem",["name"]="Eagle Gas Airstrike"},["DBB6C961C59FADC1"]={["kind"]="weapon",["name"]="P/40-K Bolt Pistol"},["DCD1C835407EF7BA"]={["kind"]="weapon",["name"]="SG-97 Sweeper"},["DDEE9646723E09D3"]={["kind"]="stratagem",["name"]="GR-8 Recoilless Rifle"},["DE18775FA447A9BF"]={["kind"]="weapon",["name"]="MS-11 Solo Silo"},["E3B6AEDD07FCB464"]={["kind"]="weapon",["name"]="CQC-19 Stun Lance"},["E44B691DC039A505"]={["kind"]="stratagem",["name"]="Eagle 500kg Bomb"},["E5796355A8FD67E0"]={["kind"]="weapon",["name"]="R-4 Hyena"},["E6D932BE83729076"]={["kind"]="weapon",["name"]="R-6 Deadeye"},["E85E623F93F96FB3"]={["kind"]="weapon",["name"]="CQC-72 Entrenchment Tool"},["E8D5F49AD7780E54"]={["kind"]="weapon",["name"]="PLAS-45 Epoch"},["E90F771A36FB441E"]={["kind"]="stratagem",["name"]="FLAM-40 Flamethrower"},["E91F569C2AD8AF01"]={["kind"]="weapon",["name"]="P-34 Breacher"},["EB725C39FC38B87C"]={["kind"]="throwable",["name"]="G-13 Incendiary Impact"},["EB95609DCBAD53FE"]={["kind"]="stratagem",["name"]="CQC-1 One True Flag"},["EC3575E7A93793BB"]={["kind"]="stratagem",["name"]="Orbital Laser"},["ED13DDC480EC6910"]={["kind"]="stratagem",["name"]="FX-12 Shield Generator Relay"},["EE4C107B941AB7F4"]={["kind"]="throwable",["name"]="G/40-K Melta Mine"},["EEA5E3CEF1E12C14"]={["kind"]="weapon",["name"]="PLAS-1 Scorcher"},["EF66B417EDC3B1D6"]={["kind"]="stratagem",["name"]="Orbital 380mm HE Barrage"},["EF85D6CF58E31D70"]={["kind"]="stratagem",["name"]="A/G-16 Gatling Sentry"},["F00C349422E8E320"]={["kind"]="stratagem",["name"]="MD-6 Anti-Personnel Minefield"},["F0338468DCDB6A6C"]={["kind"]="weapon",["name"]="R-72 Censor"},["F49227A0630A3F7F"]={["kind"]="weapon",["name"]="CB-9 Exploding Crossbow"},["F7B35A9C5AE340B6"]={["kind"]="throwable",["name"]="K-2 Throwing Knife"},["F992CE97577C8A7F"]={["kind"]="weapon",["name"]="VG-70 Variable"},["FB3A19078694708A"]={["kind"]="weapon",["name"]="PLAS-101 Purifier"},["FBE75EC44E7C9A50"]={["kind"]="stratagem",["name"]="MS-11 Solo Silo"},["FCD8A6E67EAC635A"]={["kind"]="weapon",["name"]="CQC-2 Saber"},["FDE262593307CA2F"]={["kind"]="stratagem",["name"]="LAS-98 Laser Cannon"},["FE3B29B2CFA63F9B"]={["kind"]="weapon",["name"]="GL-52 De-Escalator"}},["summary"]={["displayNames"]=21,["enemyCatalogIds"]=177,["kill"]=129,["named"]=336,["sources"]=219,["types"]=501,["unresolvedIds"]=165}}

end)()
local data=(function()
-- BFV MDL3 mdl3.2: baked build-25988413 roots (work/natives_1023.json) and explosion catalogue
return {roots={["corpses"]={["count"]=24,["descriptors"]=64,["global"]=47061720,["maxRecords"]=512,["origin"]=60,["records"]=72,["stride"]=72},["destruction"]={["count"]=12,["descriptors"]=16432,["flags"]=8,["global"]=47060736,["holes"]={["095686275A113614"]="shrieker",["0DF874E208040D2F"]="base",["36CC8EAD2BB18D78"]="hiveguard",["3A2CEF12ED32A088"]="bile_titan",["4776A1CF3F19A13B"]="stalker",["7E4C6B45BCC45C3F"]="warrior_captive",["8901F188DB366B4B"]="scavenger",["8C31B749759CBD61"]="warrior",["97DD3178E9F0AB70"]="prowler",["9B58C95349D051F9"]="spitter",["9D8632A79C2D9789"]="warrior_tutorial",["B6A181ADCF547AEB"]="warrior_ceiling",["BC2AF8548C6D5E06"]="hunter",["D666AA61D804D311"]="scavenger_captive",["F78BF0FF5C62140D"]="boomer"},["levelUnit"]={["method"]=2730144,["methodBytes"]="488d4148c3",["sceneGraphOffset"]=72,["vtable"]=24202960},["maxInstances"]=1024,["records"]=810872,["stage"]=7,["stride"]=12,["unit"]=0,["world"]=48400248,["worldIndex"]=24624},["engine"]={["entities"]=29076544,["generationSize"]=128,["generations"]=136,["indexMask"]=4194303,["poses"]=40,["sceneGraphMethod"]=2675616,["sceneGraphMethodBytes"]="488d4160c3",["sceneGraphOffset"]=96,["translation"]=48,["unitCount"]=152,["unitGenerations"]=160,["unitId"]=8,["unitObjects"]=136,["unitVtable"]=24202096,["units"]=28014328},["explosion"]={["capacity"]=256,["count"]=32,["entry"]=40,["entryCreditor"]=24,["entryOwner"]=20,["entrySource"]=16,["entryType"]=12,["kicked"]=36,["perFrame"]=8,["queue"]=48400296,["settingsTable"]=51938432,["stride"]=152,["typeBound"]=425},["health"]={["buckets"]=4144,["capacity"]=4112,["descriptor"]={["entity"]=8,["flags"]=20,["goid"]=16,["size"]=24,["type"]=0,["unit"]=12},["descriptors"]=4168,["extArray"]=4192,["extFields"]={["maxHealth"]=20},["extStride"]=28,["global"]=47061048,["hashCapacity"]=4152,["hashEmpty"]=4156,["hashMultiplier"]=4160,["header"]=4112,["headerSize"]=88,["live"]=4128,["maxRecords"]=4096,["record"]={["downCreditor"]=80,["downDealer"]=72,["downOwner"]=68,["health"]=20,["lastCreditor"]=56,["lastOwner"]=48,["life"]=412,["sinceDamage"]=420},["records"]=4184,["stride"]=440},["playerAvatars"]={["avatarId"]=936,["avatarIdStride"]=32,["entities"]=47071672,["entityBase"]=15944168,["entityStride"]=24,["lifecycle"]=736,["lifecycleNames"]={["2"]="waiting_for_respawn",["3"]="spawned"},["lifecycleStride"]=56,["mapCapacity"]=15878552,["mapEmpty"]=15878556,["mapMultiplier"]=15878560,["mapSlots"]=15878544,["noNetworkId"]=32767},["players"]={["count"]=132,["descriptorEntity"]=8,["descriptors"]=232,["global"]=47060504,["localPeer"]=45976,["localUser"]=48464424,["maxPlayers"]=4,["peerStride"]=56,["peers"]=712},["source"]={["build"]="25988413",["derived_from"]="0.31.3 event natives (0926 code: all 293 pins at delta 0) ported to DumpTest/output20261023 recovered images",["exe"]={["size"]=44032000,["stamp"]=1792510989},["game"]={["size"]=54009856,["stamp"]=1792524381},["inferred"]={"engine.poses=0x28 / engine.translation=0x30 (Unit.world_position body absent from the partial exe recovery)","destruction record unit +0 / flags +8 (disp 0xC5F78/0xC5F80 occurrence counts identical 14/45; stage getter exact)","explosion type numbering: bound grew 0x1A7->0x1A9; names are remapped at run time against settings-record radii"}},["state"]={["descriptorEntity"]=8,["descriptorFlags"]=20,["game"]=47060232,["gameMode"]=47061072,["gameModeCount"]=8,["gameModeDescriptor"]=56,["gameModeType"]=64,["mission"]=4,["modeNames"]={"None","Mission","Horde","Opportunity","Tutorial","Blitz","Gloom","Infiltration"},["names"]={"None","Splash","TitleScreen","Ship","Mission","PrepareShip","PrepareMission","PrepareTestLevel","PrepareDebugMission"},["state"]=705180},["stats"]={["entryStride"]=20,["entryValue"]=4,["indexCapacity"]=228704,["indexEmpty"]=228708,["indexMultiplier"]=228712,["indexSlots"]=228696,["keys"]={["dealt_damage"]=1551509808,["dealt_kills"]=3566519756,["projectiles_fired"]=1448579290,["projectiles_hit"]=2306495825,["received_deaths"]=2641135157},["maxPlayers"]=4,["recordBase"]=228760,["recordStride"]=40,["score"]=47062176,["sourceBlocks"]=64,["sourceEntries"]=8,["sourceEntryCount"]=16,["sourceStride"]=328,["sources"]=24,["tableCapacity"]=8,["tableEmpty"]=12,["tableEntries"]=0,["tableMultiplier"]=16},["wielder"]={["descriptorEntity"]=8,["descriptorStride"]=24,["descriptors"]=15944160,["entities"]=47071672,["entityMap"]=15845752,["inventory"]=47061224,["inventoryHash"]=40,["recordStride"]=48,["records"]=80,["selection"]=28,["selections"]={{["offset"]=0,["proven"]=true,["slot"]="primary"},{["offset"]=4,["proven"]=true,["slot"]="secondary"},{["offset"]=8,["proven"]=false,["slot"]="support"},{["offset"]=16,["proven"]=false,["slot"]="held_item"},{["offset"]=16,["proven"]=false,["slot"]="held_item"},{["offset"]=12,["proven"]=false,["slot"]="unknown"}},["slotCount"]=5,["slotStride"]=80,["slots"]=96,["stride"]=464,["wielder"]=47062992,["wielderHash"]=48}},explosions={["aliases"]={["support_weapon/rl77_airburst_rocket_launcher/bomblet"]="support_weapon/rl77_airburst_rocket_launcher/function_expiry/shrapnel_expiry"},["build"]="F5FEE03DCFDB",["explosions"]={["backpack/b100_portable_hellbomb/behavior"]={["type"]=125,["values"]={17.0,25.0,45.0,0}},["backpack/lift182_warp_pack/displacement"]={["type"]=254,["values"]={1.4,1.5,2.0,0}},["enemy/assault_walker/impact"]={["type"]=372,["values"]={0.6,3.0,5.0,0}},["enemy/assault_walker/impact_2"]={["type"]=397,["values"]={1.0,3.0,5.0,0}},["enemy/assault_walker/inventory_detonation"]={["type"]=263,["values"]={1.2,6.0,8.0,0}},["enemy/big_walker_turret_cannon/impact"]={["type"]=9,["values"]={1.2,6.0,8.0,0}},["enemy/bile_titan/ability"]={["type"]=262,["values"]={1.0,2.5,3.0,0}},["enemy/bile_titan/ragdoll_crash"]={["type"]=352,["values"]={2.0,5.0,6.0,0}},["enemy/bile_titan/spray_impact"]={["type"]=118,["values"]={1.0,2.2,2.5,0}},["enemy/boomer/ability"]={["type"]=275,["values"]={4.0,10.0,11.0,0}},["enemy/boomer/impact"]={["type"]=6,["values"]={1.0,8.0,14.0,0}},["enemy/bug_larva_container_backpack/behavior"]={["type"]=418,["values"]={0.4,4.0,12.0,0}},["enemy/canister/detonation"]={["type"]=47,["values"]={7.0,10.0,4.0,0}},["enemy/conscript_backpack_lmg/detonation"]={["type"]=100,["values"]={0.7,1.5,3.0,0}},["enemy/conscript_jumppack/detonation"]={["type"]=133,["values"]={2.0,3.0,3.0,0}},["enemy/conscript_shotgun/detonation"]={["type"]=131,["values"]={0.4,4.0,12.0,0}},["enemy/crusher/ability"]={["type"]=246,["values"]={1.0,1.8,3.0,0}},["enemy/cyborg_elite/impact"]={["type"]=357,["values"]={0.5,1.0,1.5,0}},["enemy/cyborg_elite_female/inventory_detonation"]={["type"]=329,["values"]={1.2,6.0,8.0,0}},["enemy/cyborg_elite_rusher/inventory_detonation"]={["type"]=17,["values"]={8.0,8.0,0.0,0}},["enemy/dropship/behavior"]={["type"]=153,["values"]={5.0,12.0,18.0,0}},["enemy/dropship/vehicle_crash"]={["type"]=81,["values"]={2.0,4.0,8.0,0}},["enemy/dropship/vehicle_crash_2"]={["type"]=386,["values"]={4.0,8.0,16.0,0}},["enemy/gatekeeper/impact"]={["type"]=99,["values"]={1.0,3.0,5.0,0}},["enemy/gatekeeper/impact_2"]={["type"]=319,["values"]={0.5,1.5,2.5,0}},["enemy/gazer/behavior"]={["type"]=57,["values"]={3.0,5.0,4.0,0}},["enemy/gunship/behavior"]={["type"]=39,["values"]={2.4,12.0,18.0,0}},["enemy/gunship/behavior_2"]={["type"]=43,["values"]={0.8,8.0,25.0,0}},["enemy/gunship/vehicle_crash"]={["type"]=35,["values"]={4.0,8.0,16.0,0}},["enemy/gunship/vehicle_crash_2"]={["type"]=306,["values"]={2.0,4.0,8.0,0}},["enemy/hive_lord/ability"]={["type"]=31,["values"]={40.0,40.0,10.0,0}},["enemy/hive_lord/ability/shrapnel_impact"]={["type"]=116,["values"]={3.0,4.0,5.0,0}},["enemy/hive_lord/ability_10"]={["type"]=378,["values"]={28.0,28.0,10.0,0}},["enemy/hive_lord/ability_2"]={["type"]=89,["values"]={25.0,25.0,10.0,0}},["enemy/hive_lord/ability_3"]={["type"]=105,["values"]={20.0,20.0,20.0,36}},["enemy/hive_lord/ability_4"]={["type"]=163,["values"]={10.0,12.0,12.0,12}},["enemy/hive_lord/ability_5"]={["type"]=255,["values"]={40.0,40.0,10.0,34}},["enemy/hive_lord/ability_6"]={["type"]=260,["values"]={17.0,17.0,6.0,0}},["enemy/hive_lord/ability_7"]={["type"]=274,["values"]={20.0,20.0,20.0,0}},["enemy/hive_lord/ability_8"]={["type"]=286,["values"]={20.0,20.0,20.0,0}},["enemy/hive_lord/ability_9"]={["type"]=322,["values"]={9.0,12.0,12.0,0}},["enemy/hive_lord/impact"]={["type"]=356,["values"]={7.0,8.0,6.0,0}},["enemy/illuminate_attack_ship/impact"]={["type"]=344,["values"]={2.0,3.5,5.0,0}},["enemy/illuminate_attack_ship/vehicle_crash"]={["type"]=58,["values"]={2.0,4.0,8.0,0}},["enemy/illuminate_attack_ship/vehicle_crash_2"]={["type"]=228,["values"]={4.0,8.0,16.0,0}},["enemy/illuminate_war_machine/ragdoll_crash"]={["type"]=93,["values"]={2.0,5.0,6.0,0}},["enemy/illuminate_war_machine/ragdoll_crash_2"]={["type"]=202,["values"]={2.0,5.0,6.0,0}},["enemy/illuminate_warmachine_bombball/detonation"]={["type"]=174,["values"]={3.0,5.0,7.0,0}},["enemy/impaler_tentacle/ability"]={["type"]=139,["values"]={1.8,2.8,2.8,0}},["enemy/impaler_tentacle/ability_2"]={["type"]=401,["values"]={5.0,5.0,5.0,0}},["enemy/jet_champion/behavior"]={["type"]=143,["values"]={0.4,4.0,12.0,0}},["enemy/lieutenant_artillery/behavior"]={["type"]=40,["values"]={0.4,4.0,12.0,0}},["enemy/lieutenant_ivory_legion/impact"]={["type"]=252,["values"]={1.0,4.0,5.0,0}},["enemy/lieutenant_jetpack/detonation"]={["type"]=132,["values"]={3.0,5.0,5.0,0}},["enemy/obj_asset_hijack_tech_hub_nexus_machine/ability"]={["type"]=76,["values"]={3.0,5.0,4.0,0}},["enemy/power_generator/behavior"]={["type"]=383,["values"]={7.0,14.0,18.0,0}},["enemy/rupture_charger/ability"]={["type"]=10,["values"]={1.6,8.0,12.0,0}},["enemy/rupture_charger/ability_2"]={["type"]=165,["values"]={4.0,12.0,18.0,0}},["enemy/rupture_charger/ability_3"]={["type"]=239,["values"]={1.0,8.0,8.0,0}},["enemy/rupture_charger/ability_4"]={["type"]=292,["values"]={1.0,5.0,9.0,0}},["enemy/rupture_charger/ability_5"]={["type"]=320,["values"]={0.4,4.0,12.0,0}},["enemy/rupture_charger/ability_6"]={["type"]=384,["values"]={1.6,8.0,12.0,0}},["enemy/rupture_spewer/inventory_detonation"]={["type"]=196,["values"]={3.0,5.0,6.0,0}},["enemy/scavenger_gloom/behavior"]={["type"]=296,["values"]={1.0,2.0,2.5,0}},["enemy/scavenger_spitter/behavior"]={["type"]=71,["values"]={1.0,2.0,2.5,0}},["enemy/siege_engine/ability"]={["type"]=85,["values"]={0.6,7.0,10.0,0}},["enemy/siege_engine/ability_2"]={["type"]=146,["values"]={2.0,12.0,25.0,0}},["enemy/siege_engine/ability_3"]={["type"]=218,["values"]={5.0,12.0,18.0,0}},["enemy/siege_engine/ability_4"]={["type"]=295,["values"]={1.0,4.0,6.0,0}},["enemy/siege_engine/ability_5"]={["type"]=313,["values"]={0.6,7.0,10.0,0}},["enemy/siege_engine/impact"]={["type"]=107,["values"]={1.2,6.0,8.0,0}},["enemy/siege_engine/impact_2"]={["type"]=391,["values"]={2.0,7.0,5.0,0}},["enemy/soldier_rpg/behavior"]={["type"]=187,["values"]={0.5,1.0,8.0,0}},["enemy/soldier_rpg/impact"]={["type"]=91,["values"]={0.65,1.65,3.15,0}},["enemy/spawner/ragdoll_crash"]={["type"]=402,["values"]={2.0,5.0,6.0,0}},["enemy/spore_burst_bile_titan/behavior"]={["type"]=231,["values"]={10.0,17.0,22.0,0}},["enemy/spore_burst_bile_titan/spray_impact"]={["type"]=345,["values"]={2.25,6.0,2.5,0}},["enemy/spore_burst_hunter/behavior"]={["type"]=138,["values"]={1.5,3.0,6.0,0}},["enemy/spore_burst_warrior/behavior"]={["type"]=265,["values"]={2.0,4.0,8.0,0}},["enemy/tank_rocketlauncher/behavior"]={["type"]=272,["values"]={0.9,1.0,1.1,0}},["enemy/tank_turret_base/impact"]={["type"]=381,["values"]={1.2,6.0,8.0,0}},["enemy/tank_turret_rocketlauncher/backblast"]={["type"]=291,["values"]={1.0,8.0,9.0,0}},["enemy/tank_turret_rocketlauncher/impact"]={["type"]=408,["values"]={2.0,10.0,20.0,0}},["enemy/turret_autocannons/ability"]={["type"]=30,["values"]={17.0,25.0,45.0,0}},["enemy/turret_autocannons/ability_2"]={["type"]=53,["values"]={15.0,20.0,40.0,0}},["enemy/turret_autocannons/ability_3"]={["type"]=298,["values"]={2.4,12.0,18.0,0}},["enemy/turret_autocannons/ability_4"]={["type"]=367,["values"]={20.0,45.0,60.0,0}},["enemy/turret_autocannons/ability_5"]={["type"]=370,["values"]={10.0,15.0,15.0,0}},["enemy/turret_autocannons/ability_6"]={["type"]=394,["values"]={75.0,85.0,90.0,0}},["enemy/turret_autocannons/ability_7"]={["type"]=399,["values"]={20.0,40.0,70.0,0}},["enemy/turret_autocannons/behavior"]={["type"]=49,["values"]={14.0,30.0,32.0,0}},["enemy/turret_autocannons/behavior_2"]={["type"]=226,["values"]={1.0,1.5,2.0,0}},["enemy/turret_mortar/impact"]={["type"]=314,["values"]={1.2,6.0,8.0,0}},["enemy/warrior_acid/behavior"]={["type"]=310,["values"]={2.0,4.0,8.0,0}},["enemy/watcher/ability"]={["type"]=289,["values"]={3.0,5.0,4.0,0}},["enemy/watcher/vehicle_crash"]={["type"]=332,["values"]={1.0,2.0,1.5,0}},["entity/avatar_helldiver/behavior"]={["type"]=221,["values"]={3.0,7.0,14.0,0}},["entity/beamer_champion_gun/impact"]={["type"]=358,["values"]={2.0,4.0,4.5,0}},["entity/beamer_champion_gun_direct/impact"]={["type"]=280,["values"]={2.0,4.0,4.5,0}},["entity/caltrops_grenade/detonation"]={["type"]=230,["values"]={1.0,10.0,15.0,0}},["entity/caltrops_mine/detonation"]={["type"]=62,["values"]={1.2,5.0,7.0,0}},["entity/cha_battlefront_seaf_medic/inventory_detonation"]={["type"]=330,["values"]={2.0,6.0,7.0,0}},["entity/cha_hive_lord_back_shell/gib"]={["type"]=414,["values"]={4.0,8.0,16.0,0}},["entity/conscript_grenade_incendiary/detonation"]={["type"]=318,["values"]={1.0,7.0,9.0,0}},["entity/cyborg_production_unit/ability"]={["type"]=293,["values"]={50.0,100.0,100.0,0}},["entity/cyborg_siege_engine_sarcophagus/gib"]={["type"]=122,["values"]={2.0,4.0,3.0,0}},["entity/cyborg_siege_engine_sarcophagus_left_door/gib"]={["type"]=84,["values"]={1.0,3.0,2.0,0}},["entity/eagle_missile/missile_impact"]={["type"]=232,["values"]={4.0,12.0,15.0,0}},["entity/explosive_gas_chimney/ability"]={["type"]=120,["values"]={1.4,7.0,10.0,0}},["entity/habs_barrel_fuel/detonation"]={["type"]=161,["values"]={0.4,4.0,8.0,0}},["entity/helldiver_dummy/behavior"]={["type"]=147,["values"]={1.0,2.0,3.0,0}},["entity/idle_sam_site/impact"]={["type"]=334,["values"]={10.0,20.0,60.0,0}},["entity/il_city_cannon/impact"]={["type"]=287,["values"]={4.0,12.0,18.0,0}},["entity/illuminate_adept_circle/detonation"]={["type"]=241,["values"]={1.5,1.5,1.6,0}},["entity/jet_champion_grenade_he/detonation"]={["type"]=363,["values"]={3.0,5.0,6.0,0}},["entity/pathfinder_lightspear/impact"]={["type"]=212,["values"]={0.5,1.0,1.5,0}},["entity/seaf_gun/impact"]={["type"]=42,["values"]={4.0,12.0,18.0,0}},["entity/soldier_riotgun/impact"]={["type"]=244,["values"]={1.0,1.5,3.0,0}},["stratagem/aac8_autocannon_sentry/impact"]={["type"]=234,["values"]={2.0,6.0,8.0,0}},["stratagem/agm17_gas_mortar_sentry/impact"]={["type"]=185,["values"]={2.0,7.0,7.0,0}},["stratagem/am12_mortar_sentry/impact"]={["type"]=360,["values"]={3.0,9.0,13.0,0}},["stratagem/am23_ems_mortar_sentry/expiry"]={["type"]=180,["values"]={1.0,10.0,12.0,0}},["stratagem/am23_ems_mortar_sentry/impact"]={["type"]=150,["values"]={1.0,2.0,3.0,0}},["stratagem/amls4x_rocket_sentry/impact"]={["type"]=315,["values"]={1.0,4.0,6.0,0}},["stratagem/eagle_110mm_rocket_pods/impact"]={["type"]=50,["values"]={2.5,5.0,6.5,0}},["stratagem/eagle_110mm_rocket_pods/magazine_impact"]={["type"]=109,["values"]={1.6,5.0,8.0,0}},["stratagem/eagle_110mm_rocket_pods/magazine_impact_2"]={["type"]=374,["values"]={2.5,5.0,6.5,0}},["stratagem/eagle_110mm_rocket_pods/payload_impact"]={["type"]=229,["values"]={1.6,5.0,8.0,0}},["stratagem/eagle_500kg_bomb/payload_expiry"]={["type"]=277,["values"]={10.0,25.0,35.0,0}},["stratagem/eagle_500kg_bomb/payload_impact"]={["type"]=193,["values"]={1.0,3.0,6.0,0}},["stratagem/eagle_airstrike/payload_impact"]={["type"]=194,["values"]={5.0,10.0,14.0,0}},["stratagem/eagle_cluster_bomb/payload_expiry"]={["type"]=417,["values"]={1.0,2.0,10.0,8}},["stratagem/eagle_cluster_bomb/payload_expiry/shrapnel_impact"]={["type"]=162,["values"]={3.0,6.0,8.0,0}},["stratagem/eagle_gas_airstrike/payload_impact"]={["type"]=331,["values"]={1.0,12.0,15.0,0}},["stratagem/eagle_napalm_airstrike/payload_impact"]={["type"]=359,["values"]={2.0,10.0,15.0,0}},["stratagem/eagle_smoke_strike/payload_impact"]={["type"]=75,["values"]={12.0,12.0,0.0,0}},["stratagem/eat12_antitank_emplacement/impact"]={["type"]=46,["values"]={3.0,6.0,7.0,0}},["stratagem/exo45_patriot_exosuit/vehicle_crash"]={["type"]=119,["values"]={0.75,1.5,2.5,0}},["stratagem/exo45_patriot_exosuit/vehicle_crash_2"]={["type"]=422,["values"]={1.0,2.0,3.0,0}},["stratagem/m102_gunner_frv/ability"]={["type"]=179,["values"]={0.8,8.0,12.0,0}},["stratagem/m104_incinerator_frv/ability"]={["type"]=250,["values"]={5.3,16.0,20.0,0}},["stratagem/m104_incinerator_frv/ability_2"]={["type"]=256,["values"]={10.0,25.0,35.0,0}},["stratagem/md17_antitank_mines/mine"]={["type"]=178,["values"]={3.0,7.0,14.0,0}},["stratagem/md6_antipersonnel_minefield/mine"]={["type"]=366,["values"]={1.2,5.0,7.0,0}},["stratagem/md8_gas_mines/mine"]={["type"]=270,["values"]={2.0,6.0,6.0,0}},["stratagem/mdi4_incendiary_mines/mine"]={["type"]=72,["values"]={1.2,4.0,7.0,0}},["stratagem/nux223_hellbomb/behavior"]={["type"]=242,["values"]={17.0,25.0,45.0,0}},["stratagem/orbital_120mm_he_barrage/shell_impact"]={["type"]=176,["values"]={3.3,10.0,11.0,0}},["stratagem/orbital_120mm_he_barrage/shell_impact_2"]={["type"]=213,["values"]={3.3,10.0,11.0,0}},["stratagem/orbital_380mm_he_barrage/shell_impact"]={["type"]=94,["values"]={4.0,12.0,18.0,0}},["stratagem/orbital_380mm_he_barrage/shell_impact_2"]={["type"]=301,["values"]={4.0,12.0,18.0,0}},["stratagem/orbital_airburst_strike/shell_expiry"]={["type"]=379,["values"]={0.2,0.5,4.0,12}},["stratagem/orbital_airburst_strike/shell_expiry/shrapnel_impact"]={["type"]=106,["values"]={3.0,6.0,8.0,0}},["stratagem/orbital_ems_strike/shell_impact"]={["type"]=188,["values"]={1.0,13.0,20.0,0}},["stratagem/orbital_gas_strike/shell_impact"]={["type"]=82,["values"]={1.0,15.0,20.0,0}},["stratagem/orbital_gatling_barrage/shell_impact"]={["type"]=266,["values"]={1.5,4.5,6.5,0}},["stratagem/orbital_napalm_barrage/shell_impact"]={["type"]=63,["values"]={3.3,10.0,11.0,0}},["stratagem/orbital_napalm_barrage/shell_impact_2"]={["type"]=74,["values"]={3.3,10.0,11.0,0}},["stratagem/orbital_precision_strike/shell_impact"]={["type"]=343,["values"]={4.0,12.0,18.0,0}},["stratagem/orbital_railcannon_strike/orbital_expiry"]={["type"]=52,["values"]={2.5,2.5,10.0,0}},["support_weapon/40k_meltagun/overcharge"]={["type"]=321,["values"]={3.0,4.0,5.0,0}},["support_weapon/ac8_autocannon/function_impact"]={["type"]=380,["values"]={2.0,7.0,8.0,30}},["support_weapon/ac8_autocannon/impact"]={["type"]=404,["values"]={2.0,4.0,5.5,0}},["support_weapon/bflam80_cremator/ability"]={["type"]=308,["values"]={0.6,7.0,10.0,0}},["support_weapon/bmd_c4_pack/detonation"]={["type"]=166,["values"]={3.0,7.0,8.0,0}},["support_weapon/cqc20_breaching_hammer/ability"]={["type"]=19,["values"]={0.5,3.0,12.0,0}},["support_weapon/eat17_expendable_antitank/backblast"]={["type"]=204,["values"]={1.0,6.0,7.0,0}},["support_weapon/eat17_expendable_antitank/impact"]={["type"]=376,["values"]={1.5,3.0,6.0,0}},["support_weapon/eat411_leveller/impact"]={["type"]=184,["values"]={10.0,25.0,35.0,0}},["support_weapon/eat700_expendable_napalm/impact"]={["type"]=316,["values"]={1.6,8.0,10.0,20}},["support_weapon/eat700_expendable_napalm/impact/shrapnel_impact"]={["type"]=26,["values"]={1.6,5.0,5.0,0}},["support_weapon/faf14_spear/impact"]={["type"]=304,["values"]={1.5,3.0,6.0,0}},["support_weapon/gl21_grenade_launcher/impact"]={["type"]=361,["values"]={3.5,7.5,8.0,0}},["support_weapon/gl28_beltfed_grenade_launcher/impact"]={["type"]=393,["values"]={2.0,4.0,5.5,0}},["support_weapon/gl52_deescalator/impact"]={["type"]=41,["values"]={1.0,3.0,4.0,0}},["support_weapon/gr8_recoilless_rifle/backblast"]={["type"]=307,["values"]={1.0,8.0,9.0,0}},["support_weapon/gr8_recoilless_rifle/function_impact"]={["type"]=294,["values"]={3.0,7.5,12.0,0}},["support_weapon/gr8_recoilless_rifle/impact"]={["type"]=248,["values"]={1.5,3.0,6.0,0}},["support_weapon/las98_laser_cannon/ability"]={["type"]=190,["values"]={0.4,4.0,8.0,0}},["support_weapon/las99_quasar_cannon/impact"]={["type"]=67,["values"]={1.5,3.0,6.0,0}},["support_weapon/mls4x_commando/backblast"]={["type"]=264,["values"]={1.0,2.0,3.0,0}},["support_weapon/mls4x_commando/impact"]={["type"]=148,["values"]={1.0,2.0,4.0,0}},["support_weapon/ms11_solo_silo/ability"]={["type"]=172,["values"]={5.0,10.0,15.0,0}},["support_weapon/ms11_solo_silo/detonation"]={["type"]=135,["values"]={10.0,25.0,35.0,0}},["support_weapon/ms11_solo_silo/explosive_40"]={["type"]=420,["values"]={3.0,6.0,6.0,0}},["support_weapon/plas45_epoch/charge_2_expiry"]={["type"]=407,["values"]={3.0,4.0,5.0,0}},["support_weapon/plas45_epoch/impact"]={["type"]=227,["values"]={2.3,3.0,4.0,0}},["support_weapon/rl77_airburst_rocket_launcher/function_expiry"]={["type"]=300,["values"]={3.0,5.0,7.0,25}},["support_weapon/rl77_airburst_rocket_launcher/function_expiry/shrapnel_expiry"]={["type"]=7,["values"]={4.0,6.0,8.0,0}},["support_weapon/rl77_airburst_rocket_launcher/impact"]={["type"]=325,["values"]={3.0,5.0,7.0,25}},["support_weapon/s11_speargun/expiry"]={["type"]=97,["values"]={2.0,5.0,7.0,0}},["support_weapon/stax3_wasp_launcher/function_impact"]={["type"]=87,["values"]={3.0,5.0,7.0,7}},["support_weapon/stax3_wasp_launcher/impact"]={["type"]=373,["values"]={2.5,5.0,7.0,0}},["throwable/g109_urchin/detonation"]={["type"]=369,["values"]={2.0,4.0,1.0,0}},["throwable/g10_incendiary/detonation"]={["type"]=224,["values"]={1.0,7.0,9.0,0}},["throwable/g123_thermite/detonation"]={["type"]=201,["values"]={1.5,2.5,4.0,0}},["throwable/g12_high_explosive/detonation"]={["type"]=175,["values"]={2.5,7.0,9.0,0}},["throwable/g13_incendiary_impact/detonation"]={["type"]=69,["values"]={1.0,7.0,9.0,0}},["throwable/g142_pyrotech/detonation"]={["type"]=409,["values"]={2.5,5.0,7.0,0}},["throwable/g16_impact/detonation"]={["type"]=342,["values"]={2.5,7.0,8.0,0}},["throwable/g23_stun/detonation"]={["type"]=220,["values"]={1.0,10.0,15.0,0}},["throwable/g31_arc/detonation"]={["type"]=157,["values"]={1.0,10.0,15.0,0}},["throwable/g3_smoke/detonation"]={["type"]=28,["values"]={8.0,8.0,0.0,0}},["throwable/g40k_melta_mine/detonation"]={["type"]=368,["values"]={2.5,6.0,15.0,0}},["throwable/g48_giga_grenade/detonation"]={["type"]=96,["values"]={2.0,12.0,16.0,0}},["throwable/g4_gas/detonation"]={["type"]=177,["values"]={2.0,7.0,7.0,0}},["throwable/g50_seeker/detonation"]={["type"]=385,["values"]={3.5,7.0,8.0,0}},["throwable/g60_antitank_seeker/detonation"]={["type"]=351,["values"]={4.0,12.0,15.0,0}},["throwable/g6_frag/detonation"]={["type"]=257,["values"]={4.0,10.0,14.0,35}},["throwable/g7_pineapple/detonation"]={["type"]=8,["values"]={4.0,10.0,14.0,18}},["throwable/g7_pineapple/detonation/shrapnel_expiry"]={["type"]=44,["values"]={2.5,5.0,14.0,0}},["throwable/g89_smokescreen/detonation"]={["type"]=237,["values"]={5.0,5.0,0.0,0}},["throwable/g8_immolation/detonation"]={["type"]=32,["values"]={4.0,10.0,10.0,0}},["throwable/gsh39_shield/detonation"]={["type"]=159,["values"]={0.4,4.0,8.0,0}},["throwable/ted63_dynamite/detonation"]={["type"]=80,["values"]={6.0,12.0,16.0,0}},["throwable/tm1_lure_mine/detonation"]={["type"]=117,["values"]={2.0,8.0,12.0,35}},["vehicle/exo45_patriot_exosuit_slot_0/impact"]={["type"]=416,["values"]={1.0,2.0,4.0,0}},["vehicle/exo49_emancipator_exosuit_attach_turret_l/impact"]={["type"]=235,["values"]={1.5,4.5,6.0,0}},["vehicle/td110_maelstrom_slot_2/ability"]={["type"]=38,["values"]={12.0,12.0,0.0,0}},["vehicle/td110_maelstrom_slot_3/fired_ability"]={["type"]=297,["values"]={1.0,3.0,4.0,0}},["vehicle/td110_maelstrom_slot_3/fired_explosive_40"]={["type"]=11,["values"]={3.0,5.0,10.0,0}},["vehicle/td220_bastion_mk_xvi_attach_tank_gun/impact"]={["type"]=267,["values"]={3.3,10.0,11.0,0}},["weapon/argl21_onetwo_underbarrel/impact"]={["type"]=327,["values"]={2.25,6.5,8.0,0}},["weapon/cb9_exploding_crossbow/impact"]={["type"]=59,["values"]={3.0,6.0,7.0,0}},["weapon/gl15_evictor/impact"]={["type"]=268,["values"]={2.25,5.5,8.0,0}},["weapon/gp20_ultimatum/impact"]={["type"]=341,["values"]={2.0,12.0,25.0,0}},["weapon/p33_missile_pistol/impact"]={["type"]=154,["values"]={2.0,4.0,12.0,0}},["weapon/p34_breacher/fired_detonation"]={["type"]=127,["values"]={1.5,2.5,4.0,0}},["weapon/p34_breacher/impact"]={["type"]=167,["values"]={1.0,1.0,0.0,0}},["weapon/p40k_bolt_pistol/impact"]={["type"]=388,["values"]={1.0,3.5,5.0,0}},["weapon/plas101_purifier/charge_1_impact"]={["type"]=195,["values"]={1.0,2.0,2.0,0}},["weapon/plas101_purifier/impact"]={["type"]=191,["values"]={2.9,3.0,4.0,0}},["weapon/plas101_purifier/overcharge"]={["type"]=269,["values"]={0.4,2.0,3.0,0}},["weapon/plas15_loyalist/charge_1_impact"]={["type"]=197,["values"]={1.0,2.0,2.0,0}},["weapon/plas15_loyalist/charge_2_impact"]={["type"]=126,["values"]={2.9,3.0,4.0,0}},["weapon/plas15_loyalist/impact"]={["type"]=355,["values"]={0.75,1.5,2.0,0}},["weapon/plas1_scorcher/impact"]={["type"]=155,["values"]={1.0,2.0,2.0,0}},["weapon/plas39_accelerator_rifle/impact"]={["type"]=413,["values"]={1.0,2.0,2.0,0}},["weapon/plas39_accelerator_rifle/overcharge"]={["type"]=326,["values"]={0.4,2.0,3.0,0}},["weapon/r36_eruptor/impact"]={["type"]=158,["values"]={4.0,7.0,8.0,30}},["weapon/sg8p_punisher_plasma/impact"]={["type"]=290,["values"]={2.3,3.0,4.0,0}}}}}

end)()
local field_kinds={["019544309FAC4508"]={["kind"]="drone",["name"]="AX/AR-23 Guard Dog MK2 (Drone)"},["04C99523A808EF90"]={["kind"]="sentry",["name"]="A/G-16 Gatling Sentry MK2.1"},["085C1EDB038EC24E"]={["kind"]="vehicle_weapon",["name"]="M-102 Fast Recon Vehicle HMG"},["0883366204E1CCC5"]={["kind"]="enemy_turret",["name"]="Gazer"},["0C8257D1C0255593"]={["kind"]="emplacement",["name"]="E/GL-21 Grenadier Battlement"},["0E977C49DB7604F9"]={["kind"]="emplacement",["name"]="E/MG-101 HMG Emplacement"},["1448D494665D01A0"]={["kind"]="enemy_turret",["name"]="Gazer MK2"},["16474112801385B6"]={["kind"]="vehicle",["name"]="TD-220 Bastion MK XVI"},["1980D92B619FF5FE"]={["kind"]="emplacement",["name"]="E/MG-101 HMG Emplacement (Laser)"},["1FA1F596769225C2"]={["kind"]="sentry",["name"]="Bastion MK XVI Heavy Cannon"},["24510E7B16B5F7A5"]={["kind"]="emplacement",["name"]="E/MG-101 HMG Emplacement (Railgun)"},["262351741C53FF0C"]={["kind"]="enemy_turret",["name"]="Gazer Spire"},["263817187B7CE092"]={["kind"]="drone_weapon",["name"]="AX/AR-23 Guard Dog MK2 Gun (Model)"},["299C0D3DFD2F0994"]={["kind"]="sentry",["name"]="A/GM-17 Gas Mortar Sentry"},["2B11C9E4980EC479"]={["kind"]="emplacement",["name"]="E/AT-12 Anti-Tank Emplacement"},["2C66C201B2543D2C"]={["kind"]="drone_weapon",["name"]="AX/LAS-5 Rover Gun (Model)"},["2CF3488C4845F8BD"]={["kind"]="enemy_turret",["name"]="Cannon Turret"},["2D85BFE3D8717FE5"]={["kind"]="vehicle",["name"]="M-104 Incinerator FRV"},["35DBF54F016F3624"]={["kind"]="vehicle",["name"]="EXO-55 Breakthrough Exosuit"},["37079568DC86E9C6"]={["kind"]="sentry",["name"]="A/MLS-4X Rocket Sentry"},["37CDE43876BA26BB"]={["kind"]="sentry",["name"]="A/MG-43 Machine Gun Sentry"},["3D4970D1C4E640EE"]={["kind"]="drone_weapon",["name"]="AX/AR-23 Guard Dog MK3 Gun (Model)"},["439F9E65C18567DA"]={["kind"]="sentry",["name"]="Bastion MK XVI HMG"},["444880F62CA7EAE8"]={["kind"]="vehicle_weapon",["name"]="M-104 Incinerator FRV Flamer"},["4B071633584E4594"]={["kind"]="drone",["name"]="AX/ARC-3 K-9 (Drone)"},["4DF41F84668D07FB"]={["kind"]="vehicle_weapon",["name"]="M-103 Supply FRV AR Sentry"},["51A0812E3BCE2D74"]={["kind"]="sentry",["name"]="A/M-12 Mortar Sentry"},["54D86057F5DACFB9"]={["kind"]="sentry",["name"]="A/AC-8 Autocannon Sentry"},["56070F36CFFFA8A8"]={["kind"]="sentry",["name"]="A/LAS-98 Laser Sentry"},["57F27CBD5B71B0CB"]={["kind"]="sentry",["name"]="A/G-16 Gatling Sentry MK4"},["5BEEC97F4C7F4AE9"]={["kind"]="drone",["name"]="AX/LAS-5 Rover (Drone)"},["5D142C3A73EBC634"]={["kind"]="enemy_turret",["name"]="Barrager Tank Ballistic Missile"},["611BA777783B08A2"]={["kind"]="enemy_turret",["name"]="Vox Engine Cannon Turret"},["65CD4325BA23F3C6"]={["kind"]="drone_weapon",["name"]="AX/FLAM-75 Hot Dog Gun (Model)"},["68A34D32A1025F04"]={["kind"]="sentry",["name"]="A/G-16 Gatling Sentry MK5"},["73681FFD58FA1A90"]={["kind"]="sentry",["name"]="Resupply Pod AR-23"},["7956C174E9FAEFE0"]={["kind"]="drone",["name"]="AX/LAS-5 Rover MK2 (Drone)"},["79E4B3D2DA5E45E3"]={["kind"]="vehicle",["name"]="EXO-45 Patriot Exosuit"},["7B2326F6FD9C8069"]={["kind"]="vehicle",["name"]="EXO-51 Lumberer Exosuit"},["7FF0FD4572F5996F"]={["kind"]="sentry",["name"]="A/G-16 Gatling Sentry MK2"},["820CC3BAFE962858"]={["kind"]="sentry",["name"]="A/FLAM-40 Flame Sentry"},["843D18D4B5512B63"]={["kind"]="enemy_turret",["name"]="Factory Strider Cannon Turret"},["8633FF89EF4F6788"]={["kind"]="sentry",["name"]="A/AC-8 Autocannon Sentry Plasma"},["87F46B6D12BB016A"]={["kind"]="sentry",["name"]="A/G-16 Gatling Sentry MK3"},["96110F9D6B010E02"]={["kind"]="enemy_turret",["name"]="N/A"},["979E9BC6D48D1FC6"]={["kind"]="drone",["name"]="AX/FLAM-75 Hot Dog (Drone)"},["9872EEB31A5F88FD"]={["kind"]="sentry",["name"]="GATER Turret"},["9926876B2375A1BB"]={["kind"]="enemy_turret",["name"]="Bunker Turret"},["9B2140378640432E"]={["kind"]="vehicle",["name"]="M-103 Supply FRV"},["A0532C3616528CBF"]={["kind"]="drone_weapon",["name"]="AX/ARC-3 K-9 (Model)"},["A0FF2F9A0CA6992A"]={["kind"]="drone",["name"]="AX/AR-23 Guard Dog (Drone)"},["A1379C8C41A10E22"]={["kind"]="drone_weapon",["name"]="AX/AR-23 Guard Dog Plasma Gun (Model)"},["A32621E3BDE13379"]={["kind"]="drone_weapon",["name"]="AX/AR-23 Guard Dog AR-23P (Model)"},["A970CBA66FBEAA11"]={["kind"]="emplacement",["name"]="E/MG-101 HMG Emplacement MK2"},["AA4564F90CDBF5F1"]={["kind"]="sentry",["name"]="A/MG-43 Machine Gun Sentry MK2"},["ABDB2E2A0479D8CA"]={["kind"]="enemy_turret",["name"]="Cannon Turret MK2"},["B2053A1838092F8B"]={["kind"]="sentry",["name"]="A/M-23 EMS Mortar Sentry"},["B729A2BA153BCAED"]={["kind"]="drone_weapon",["name"]="AX/TX-13 Dog Breath Gun (Model)"},["B9BAF571FC8F9959"]={["kind"]="drone",["name"]="AX/TX-13 Dog Breath (Drone)"},["BC242702FB46B7E7"]={["kind"]="enemy_turret",["name"]="Vox Engine"},["C25DC40EDE0E2D16"]={["kind"]="sentry",["name"]="GATER HMG Turret"},["C2D449ECF7FACAB1"]={["kind"]="vehicle",["name"]="EXO-49 Emancipator Exosuit"},["CC21C7FFD3EBEFB9"]={["kind"]="vehicle",["name"]="M-102 Fast Recon Vehicle"},["CD28A27A79BE53D5"]={["kind"]="enemy_turret",["name"]="Command Bunker HMG"},["E0E257B37526DBE3"]={["kind"]="emplacement",["name"]="E/MG-101 HMG Emplacement (Flamethrower)"},["E9CD1D0D118886AF"]={["kind"]="vehicle",["name"]="M-102 Fast Recon Vehicle (Map Spawn)"},["EB91B90EEC279745"]={["kind"]="emplacement",["name"]="E/MG-101 HMG Emplacement (Rocket)"},["EF570293245A17C2"]={["kind"]="enemy_turret",["name"]="War Strider"},["EF85D6CF58E31D70"]={["kind"]="sentry",["name"]="A/G-16 Gatling Sentry"},["F800D5F62789246C"]={["kind"]="drone",["name"]="AX/AR-23 Guard Dog MK3 (Drone)"},["F9D5219640D65EF9"]={["kind"]="drone",["name"]="AX/AR-23 Guard Dog MK4 (Drone)"}}
local zone_names={[1014263934]="front_armor",[1074904164]="inner_torso",[1117842095]="top_wing",[1123363385]="spine2_back",[1131732613]="back_armor",[1158152972]="spine3",[1194609555]="jetpack",[1196189511]="left_track",[1199003172]="right_gun",[1224727722]="all",[1233155712]="right_arm_armor",[1236980601]="chest_left",[1267542692]="left_armor",[1335572750]="l_engine",[1354994391]="right_lower_leg",[1384596117]="body_right",[1400675795]="spine4_back",[1424712511]="front_body",[1456841867]="arms",[1458259815]="right_upper_leg",[1465779639]="legs",[1490585339]="spine1",[1514912418]="spine2",[1526575901]="tracks",[1537588878]="Body",[1585591290]="left_lower_leg",[1641858982]="right_arm_weakspot",[1688467997]="leg_left",[1711159004]="front",[1720674920]="hips",[1747222272]="spine5_back",[175142145]="left_wing",[1763196550]="l_claw",[1821991393]="left_body",[185242560]="right_wing",[1887603578]="back_upper_leg",[1891483651]="canopy",[1905059460]="left_arm_weakspot",[1913034217]="torso",[2001896312]="right_body",[2004397926]="backpack",[207409856]="leg_r",[2078196859]="left_gun",[2089514249]="wings",[2123452252]="battery",[2163760507]="spine5",[2196473125]="torso_right",[2201781677]="body_rear",[2210050933]="back_lower_leg",[221398416]="left_gun_weakspot",[2272463552]="engine_rear",[2276483060]="leg_right",[2277019301]="pods",[2308128485]="back",[2320312581]="Head",[2354409673]="head",[2385491650]="torso_left",[2402754532]="back_body",[2416935509]="right_track",[2445314871]="spine4",[2478835085]="left_upper_leg",[2536471439]="back_leg_armor_lower",[2565096628]="left_rocket",[2582166149]="damageable",[2601604451]="boss",[2620660091]="vents",[2663404237]="back_hip",[2717614348]="rocket_lower",[2730462020]="weakspot",[2739718489]="leg_l",[2790694386]="face",[2821435435]="hips_armor",[2832755985]="right_leg",[2840208157]="r_pincer",[2854072496]="body",[2909086746]="l_wing",[2948928094]="eye",[2962192068]="spine3_back",[2968472056]="Shield",[2976822860]="right_hip",[3045071863]="arm_r",[3069360885]="arm_right",[3070885404]="back_leg",[3082785318]="Gun",[3125654219]="left_leg_armor_lower",[3323647717]="shield",[3359845876]="helmet",[336654703]="bottom_wing",[3407867444]="right_leg_armor_upper",[3516278780]="right_gun_weakspot",[3566625306]="pelvis",[3587805462]="right_leg_armor_lower",[3598413126]="hull_front",[361496362]="left_arm",[364372333]="left_lower_arm",[3684440353]="left_leg_armor_upper",[3704032724]="head_armor",[3717870980]="front_top_armor",[3720320366]="engine_front",[3786949877]="cockpit_rear",[3858539604]="back_leg_armor_upper",[3923484977]="spine1_back",[3924609569]="neck",[3953879071]="left_leg",[3973094588]="antenna",[3981556994]="left_hip",[3989606979]="arm_l",[3994769596]="rocket_upper",[4015190425]="butt_lower",[4102071045]="l_pincer",[411052174]="arm_left",[4117679723]="l_tentacle",[4146306360]="r_tentacle",[4148128503]="left_arm_armor",[4202903304]="back_hatch",[4249320983]="radar",[4252801157]="Arm",[4264945427]="r_wing",[542570689]="torso_armor",[549585549]="right_lower_arm",[588415609]="pilot",[595721308]="inner_body",[600573527]="gun",[642397100]="r_claw",[672076757]="body_left",[691778481]="main",[749543552]="right_armor",[751966289]="right_tracks",[795062091]="neck_armor",[861860246]="body_front",[899273497]="right_rocket",[914123414]="right_arm",[921218793]="egg",[925828120]="turret",[932889222]="rail",[938412064]="chest",[970010167]="left_tracks",[977873299]="r_engine"}
return {events=events,explosions=data.explosions,field_kinds=field_kinds,zone_names=zone_names}
]==],
    hdh_events = [==[
local ffi=ffi
local bit=require('bit')
local O={}
local ROOTS,CATALOG,EXPLOSIONS
local H,P,A,S,E,T,C,X,EN,D
local MAX_HEALTH_RECORDS,MAX_CORPSES,MAX_HASH=1048576,200000,1048576
local u8p,u32p,f32p=ffi.typeof('const uint8_t *'),ffi.typeof('const uint32_t *'),ffi.typeof('const float *')
local READABLE={[0x02]=true,[0x04]=true,[0x08]=true,[0x20]=true,[0x40]=true,[0x80]=true}
local host,regions,nregions,clock=nil,{},0,0
local stats={reads=0,failures=0,queries=0,invalidations=0}
local images={}
local function in_image(address)
for _,im in ipairs(images)do if address>=im.lo and address<im.hi then return true end end
return false
end
local function invalidate()
for i=nregions,1,-1 do regions[i]=nil end
nregions=0;stats.invalidations=stats.invalidations+1
end
local function readable(address,size)
if type(address)~='number'or address<65536 or size<=0 or size>16777216 or address+size>=140737488355328 then return false end
local stop=address+size
for i=nregions,1,-1 do
local r=regions[i]
if r.expires<clock then regions[i]=regions[nregions];regions[nregions]=nil;nregions=nregions-1
elseif address>=r.lo and stop<=r.hi then return true end
end
local p=address
while p<stop do
stats.queries=stats.queries+1
local ok,info=pcall(host.memory.region,p)
if not ok or type(info)~='table'then return false end
local base,span,protect=tonumber(info.base),tonumber(info.size),tonumber(info.protect)or 0
if info.state~=0x1000 or not base or not span or base+span<=p
or not READABLE[bit.band(protect,0xFF)]or bit.band(protect,0x100)~=0 then return false end
if nregions<64 then nregions=nregions+1;regions[nregions]={lo=base,hi=base+span,expires=clock+(in_image(base)and 1 or 0.25)}end
p=base+span
end
return true
end
local function check(address,size)
stats.reads=stats.reads+1
if readable(address,size)then return true end
stats.failures=stats.failures+1;return false
end
local function rd(address,size)if check(address,size)then return ffi.string(ffi.cast(u8p,address),size)end end
local M32=ffi.cast(u32p,0)
local function u32(address)
if check(address,4)then
if address%4==0 then return M32[address/4]end
return ffi.cast(u32p,address)[0]
end
end
local function ptr(address)
if not check(address,8)then return nil end
local lo,hi
if address%4==0 then local i=address/4;lo,hi=M32[i],M32[i+1]
else local p=ffi.cast(u32p,address);lo,hi=p[0],p[1]end
if hi>0x7FFF then return nil end
local v=lo+hi*4294967296
return v>=65536 and v or nil
end
local Block={};Block.__index=Block
function Block:u8(o)return self.data[o]end
function Block:u32(o)if o%4==0 then return self.v32[o/4]end return ffi.cast(u32p,self.data+o)[0]end
function Block:i32(o)local v=self:u32(o);return v>=2147483648 and v-4294967296 or v end
function Block:f32(o)if o%4==0 then return self.vf[o/4]end return tonumber(ffi.cast(f32p,self.data+o)[0])end
function Block:ptr(o)
local lo,hi=self:u32(o),self:u32(o+4)
if hi>0x7FFF then return nil end
local v=lo+hi*4294967296
return v>=65536 and v or nil
end
function Block:bytes(o,n)return ffi.string(self.data+o,n)end
local function block()return setmetatable({capacity=0},Block)end
local function fill(b,address,size)
if not check(address,size)then return nil end
if b.capacity<size then
b.capacity=math.max(size,256,b.capacity*2);b.buffer=ffi.new('uint8_t[?]',b.capacity);b.data=ffi.cast(u8p,b.buffer)
b.v32,b.vf=ffi.cast(u32p,b.buffer),ffi.cast(f32p,b.buffer)
end
ffi.copy(b.buffer,ffi.cast(u8p,address),size);b.size=size
return b
end
local function s_u32(s,o)local a,b2,c,d=s:byte(o+1,o+4);return a+b2*256+c*65536+d*16777216 end
local F1=ffi.new('float[1]')
local function s_f32(s,o)ffi.copy(F1,s:sub(o+1,o+4),4);return tonumber(F1[0])end
local function s_ptr(s,o)
local lo,hi=s_u32(s,o),s_u32(s,o+4)
if hi>0x7FFF then return nil end
local v=lo+hi*4294967296
return v>=65536 and v or nil
end
local function hex64(lo,hi)return string.format('%08X%08X',hi,lo)end
local world=nil
local function module_base(name,expect)
local ok,info=pcall(host.modules.info,name or'')
local base=ok and type(info)=='table'and tonumber(info.base)
if not base then return nil,'not_ready',(name or'executable')..' not loaded' end
local header=rd(base,4096)
if not header or header:sub(1,2)~='MZ'then return nil,'not_ready','header unreadable' end
local pe=s_u32(header,60)
if pe<64 or pe+88>#header or header:sub(pe+1,pe+4)~='PE\0\0'then return nil,'mismatched','PE header' end
local stamp,size=s_u32(header,pe+8),s_u32(header,pe+80)
if stamp~=expect.stamp or size~=expect.size then
return nil,'mismatched',string.format('%s stamp %08X size %08X (baked %08X %08X)',name or'executable',stamp,size,expect.stamp,expect.size)
end
return base,size
end
local build_state,build_reason='not_ready',nil
local open_checked=-1
local function open()
if world and build_state=='matched'and clock<open_checked+5 then return world end
open_checked=clock
local game,gsize,gwhy=module_base('game.dll',ROOTS.source.game)
if not game then build_state,build_reason=gsize,gwhy;world=nil;return nil end
local exe,esize,ewhy=module_base(nil,ROOTS.source.exe)
if not exe then build_state,build_reason=esize,ewhy;world=nil;return nil end
if not world or world.game~=game or world.exe~=exe then
world={game=game,exe=exe}
images={{lo=game,hi=game+(tonumber(gsize)or 0)},{lo=exe,hi=exe+(tonumber(esize)or 0)}}
end
build_state,build_reason='matched',nil
return world
end
function O.build()return build_state,build_reason end
local function mul32(a,c)local low,high=c%65536,math.floor(c/65536);return(a*low+((a*high)%65536)*65536)%4294967296 end
local function map_value(header,key,stride,value_offset)
local h=rd(header,20)
if not h then return nil end
local slots,cap,empty,mult=s_ptr(h,0),s_u32(h,8),s_u32(h,12),s_u32(h,16)
if not slots or cap==0 or cap>1048576 or bit.band(cap,cap-1)~=0 then return nil end
local start=mul32(key,mult)
for probe=0,math.min(cap,4096)-1 do
local at=slots+((start+probe)%cap)*(stride or 8)
local k=u32(at)
if k==nil then return nil end
if k==key then return u32(at+(value_offset or 4))end
if k==empty then return nil end
end
end
local function local_peer()
local user=ptr(world.game+P.localUser)
local b=user and rd(user+P.localPeer,8)
if b then return s_u32(b,0),s_u32(b,4)end
end
local function network_entity(id)
if not id or id==A.noNetworkId then return nil end
local manager=ptr(world.game+A.entities)
local slot=manager and map_value(manager+A.mapSlots,id)
local e=slot and u32(manager+A.entityBase+slot*A.entityStride)
if not e or e==0 then return nil end
local none=EN and type(EN.none)=='number'and u32(world.game+EN.none)
if none and e==none then return nil end
return e
end
local function players(with_avatars)
local out={}
local manager=ptr(world.game+P.global)
local count=manager and u32(manager+P.count)
if not count or count>P.maxPlayers then return out end
local lo,hi=local_peer()
for slot=0,count-1 do
local b=rd(manager+P.peers+slot*P.peerStride,8)
if b then
local plo,phi=s_u32(b,0),s_u32(b,4)
local d=ptr(manager+P.descriptors+slot*8)
local p={slot=slot,peer=hex64(plo,phi),peer_lo=plo,peer_hi=phi,entity=d and u32(d+P.descriptorEntity),
is_local=plo==lo and phi==hi}
if with_avatars then p.avatar=network_entity(u32(manager+A.avatarId+slot*A.avatarIdStride))end
out[#out+1]=p
end
end
return out
end
local function player_snapshot(p)return {_pl=1,peer=p.peer,slot=p.slot,is_local=p.is_local}end
local function game_state()
local game=ptr(world.game+S.game)
local value=game and u32(game+S.state)
if not value or value>16 then return nil end
local r={state=value,name=S.names[value+1]or('state '..value),mission=false}
if value~=S.mission then return r end
local mode=ptr(world.game+S.gameMode)
if not mode or u32(mode+S.gameModeCount)~=1 then return r end
r.mission=true
local d=ptr(mode+S.gameModeDescriptor)
local flags=d and u32(d+S.descriptorFlags)
if flags then r.host=flags%2==1 end
local t=u32(mode+S.gameModeType)
r.mode=t and S.modeNames[t+1]or nil
return r
end
local function entity_type(id)
if not id or id==0 then return nil end
local manager=ptr(world.game+EN.global)
local index=manager and map_value(manager+EN.map,id)
if not index or index==4294967295 or index>=0x100000 then return nil end
local d=rd(manager+EN.descriptors+index*EN.descriptorStride,EN.descriptorStride)
if not d or s_u32(d,EN.descriptorEntity)~=id then return nil end
return hex64(s_u32(d,0),s_u32(d,4))
end
local function unit_position(unit,level)
if type(unit)~='number'or unit<=0 or unit>=4294967296 then return nil end
local index,generation=unit%4194304,math.floor(unit/4194304)%256
local registry=ptr(world.exe+E.units)
if not registry then return nil end
local count,gens,objects=u32(registry+E.unitCount),ptr(registry+E.unitGenerations),ptr(registry+E.unitObjects)
if not count or not gens or not objects or index>=count then return nil end
local g=rd(gens+index,1)
if not g or g:byte()~=generation then return nil end
local object=ptr(objects+index*8)
if not object or u32(object+E.unitId)~=unit then return nil end
local vtable=ptr(object)
local method=vtable and ptr(vtable+E.sceneGraphSlot)
local graph
if method==world.exe+E.sceneGraphMethod then graph=E.sceneGraphOffset
elseif level and vtable==world.exe+D.levelUnit.vtable and method==world.exe+D.levelUnit.method then graph=D.levelUnit.sceneGraphOffset
else return nil end
local poses=ptr(object+graph+E.poses)
local b=poses and rd(poses+E.translation,12)
if not b then return nil end
local x,y,z=s_f32(b,0),s_f32(b,4),s_f32(b,8)
if x~=x or y~=y or z~=z or math.abs(x)>100000 or math.abs(y)>100000 or math.abs(z)>100000 then return nil end
return {_p=1,x=x,y=y,z=z}
end
local function identity(type_hex)
return CATALOG.entities[type_hex]or{id='entity/v1/unresolved/'..tostring(type_hex),kill=false}
end
local function source_name(type_hex)
local s=(CATALOG.sources and CATALOG.sources[type_hex])or CATALOG.entities[type_hex]
return s and s.name or nil
end
local Q={now=0,frame=0,epoch=0,in_mission=false,queue={},n=0,after={},wanted={},gone={},ng=0}
local function wanted(name)return Q.wanted[name]==true end
local function queue(name,event)
if not Q.wanted[name]then return end
event.event=name;event.time=Q.now;event.frame=Q.frame;event.mission=event.mission or Q.epoch
event.cause=event.cause or{source='native'}
Q.n=Q.n+1;Q.queue[Q.n]={name,event}
end
local function forget(entity)Q.ng=Q.ng+1;Q.gone[Q.ng]=entity end
local SRC={}
local function source(name,events,interval,poll)
local s={name=name,events=events,interval=interval or 0,next=0,status='idle',reason=nil,poll=poll,failures=0}
SRC[#SRC+1]=s;return s
end
local function needed(s)
if s.name=='game_state'then return true end
for _,e in ipairs(s.events)do if Q.wanted[e]then return true end end
return false
end
local gs_current,gs_started
source('game_state',{'mission_started','mission_ended'},0,function()
local st=game_state()
if not st then return end
if gs_current and gs_current.name~=st.name then invalidate()end
local was=gs_current and gs_current.mission or false
local first=gs_current==nil
gs_current=st
if st.mission and not was then
Q.epoch=Q.epoch+1;Q.in_mission=true;gs_started=Q.now;invalidate()
queue('mission_started',{mission=Q.epoch,host=st.host,mode=st.mode,game_state=st.name,first_observation=first})
elseif was and not st.mission then
queue('mission_ended',{mission=Q.epoch,duration=Q.now-(gs_started or Q.now),game_state=st.name})
Q.after[#Q.after+1]=function()Q.in_mission=false;Q.epoch=Q.epoch+1;invalidate()end
end
end)
local hb={header=block(),buckets=block(),records=block(),ext=block(),pointers=block(),corpses=block()}
local known,hstamp,hfirst={},0,true
local players_cache,players_stamp
local function killer_of(lo,hi)
if lo==0 and hi==0 then return nil end
local peer=hex64(lo,hi)
if players_stamp~=hstamp then players_cache,players_stamp=players(false),hstamp end
for _,p in ipairs(players_cache)do if p.peer==peer then return player_snapshot(p),p.is_local,peer end end
return nil,false,peer
end
local function entity_payload(entry)
local info=identity(entry.type)
local h={_e=1,id=entry.entity,type=entry.type,semantic_id=info.id,name=info.name,display_name=info.display,
faction=info.faction,kind=info.kind,enemy=info.kill==true,avatar=info.avatar==true,unit=entry.unit,
network_id=entry.network_id,epoch=Q.epoch,mh=entry.max_health}
return {entity=h,entity_id=entry.entity,type=entry.type,semantic_id=h.semantic_id,name=h.name,
display_name=h.display_name,enemy=h.enemy,faction=h.faction,kind=h.kind,avatar=h.avatar,
unit_id=entry.unit,network_id=entry.network_id}
end
local function source_entity(p,prefix,id,type_hex)
if not id or id==0 then return end
p[prefix..'_entity']=id
if type_hex then
local info=identity(type_hex)
p[prefix..'_type'],p[prefix..'_name'],p[prefix..'_semantic_id']=type_hex,info.name,info.id
end
end
local function queue_death(entry,lo,hi,position,observed,corpse)
local p=entity_payload(entry)
local killer,local_killer,peer=killer_of(lo,hi)
p.killer,p.local_killer,p.killer_peer=killer,local_killer==true,peer
local own,own_type=entry.owner,entry.owner_type
if own and own==entry.entity and entry.down_owner and entry.down_owner~=entry.entity then
own,own_type,p.killer_from_down=entry.down_owner,entry.down_type,true
end
source_entity(p,'killer',own,own_type)
source_entity(p,'downed_by',entry.down_owner,entry.down_type)
p.killer_self=own~=nil and own==entry.entity
p.position,p.max_health,p.observed,p.corpse_id=position,entry.max_health,observed,corpse
queue('entity_died',p)
if peer then
local k={};for key,v in pairs(p)do k[key]=v end
queue('entity_killed',k)
end
end
local function corpses()
local manager=ptr(world.game+C.global)
local count=manager and u32(manager+C.count)
if not count or count>MAX_CORPSES then return nil end
local r={origins={},descriptors=ptr(manager+C.descriptors)}
if count==0 then return r end
local records=ptr(manager+C.records)
local b=records and fill(hb.corpses,records,count*C.stride)
if not b or not r.descriptors then return nil end
for i=0,count-1 do local origin=b:u32(i*C.stride+C.origin);if origin~=0 then r.origins[origin]=i end end
return r
end
local function corpse_entity(c,index,unit)
local d=c.descriptors and ptr(c.descriptors+index*8)
local b=d and rd(d,H.descriptor.size)
if not b or s_u32(b,H.descriptor.unit)~=unit then return nil end
return s_u32(b,H.descriptor.entity)
end
local FIELD=nil
function O.set_field(f)FIELD=f end
source('health',{'entity_spawned','entity_died','entity_killed','entity_damaged','entity_zone_damaged'},0,function()
local manager=ptr(world.game+H.global)
local h=manager and fill(hb.header,manager+H.header,H.headerSize)
if not h then return end
local base=H.header
local live,cap,hcap=h:u32(H.live-base),h:u32(H.capacity-base),h:u32(H.hashCapacity-base)
if cap==0 or cap>MAX_HEALTH_RECORDS or live>cap or hcap==0 or hcap>MAX_HASH or hcap%2~=0 then return end
local empty=h:u32(H.hashEmpty-base)
local bp,rp,dp,ep=h:ptr(H.buckets-base),h:ptr(H.records-base),h:ptr(H.descriptors-base),h:ptr(H.extArray-base)
if not bp or not rp or not dp then return end
hstamp=hstamp+1
local buckets=fill(hb.buckets,bp,hcap*8)
if not buckets then return end
local records=live>0 and fill(hb.records,rp,live*H.stride)
local ext=live>0 and ep and fill(hb.ext,ep,live*H.extStride)
local pointers=live>0 and fill(hb.pointers,dp,live*8)
if live>0 and(not records or not pointers)then return end
local R=H.record
local want_spawn,want_death,want_damage=wanted('entity_spawned'),wanted('entity_died')or wanted('entity_killed'),wanted('entity_damaged')
local zoned=FIELD and FIELD.zones_on()
local want_zone=zoned and wanted('entity_zone_damaged')
for slot=0,hcap-1 do
local entity=buckets:u32(slot*8)
if entity~=empty then
local index=buckets:u32(slot*8+4)
if index<live then
local at=index*H.stride
local descriptor=pointers:ptr(index*8)
local life,amount=records:u32(at+R.life),records:i32(at+R.health)
local entry=known[entity]
if entry and entry.descriptor~=descriptor then forget(entity);entry=nil end
if not entry then
local d=descriptor and rd(descriptor,H.descriptor.size)
if d and s_u32(d,H.descriptor.entity)==entity then
local net=s_u32(d,H.descriptor.goid)
entry={entity=entity,descriptor=descriptor,type=hex64(s_u32(d,0),s_u32(d,4)),
unit=s_u32(d,H.descriptor.unit),life=life,health=amount,network_id=net~=0x7FFF and net or nil,
max_health=ext and ext:i32(index*H.extStride+H.extFields.maxHealth)or nil}
known[entity]=entry
if want_spawn and not hfirst and life<2 then
local p=entity_payload(entry)
p.entity.pos=unit_position(entry.unit)
queue('entity_spawned',p)
end
end
end
if entry then
entry.stamp=hstamp
local zone_changes
if zoned and(want_zone or want_damage)then
if entry.zn==nil then
local okz,zl=pcall(FIELD.zones,entity,Q.now)
entry.zn=okz and type(zl)=='table'and #zl or 0
end
if entry.zn>1 and(want_zone or amount~=entry.health)then
entry.zprev=entry.zprev or{}
local okd,ch=pcall(FIELD.zone_diff,records,at,entry.zprev,entity,index,manager,descriptor,entry.max_health,Q.now)
if okd then zone_changes=ch end
end
end
local mirrored=want_damage and life<2 and amount<entry.health
and(math.max(amount,0)<math.max(entry.health,0)or(life==1 and entry.life==0))
if zone_changes and want_zone and life<2 and not mirrored then
local p=entity_payload(entry)
p.zones=zone_changes
local lo,hi=records:u32(at+R.lastCreditor),records:u32(at+R.lastCreditor+4)
local attacker,local_attacker,peer=killer_of(lo,hi)
p.attacker,p.local_attacker,p.attacker_peer=attacker,local_attacker==true,peer
local own=records:u32(at+R.lastOwner)
if own~=0 then if own~=entry.owner then entry.owner,entry.owner_type=own,entity_type(own)end;source_entity(p,'attacker',entry.owner,entry.owner_type)end
p.entity.pos=unit_position(entry.unit)
queue('entity_zone_damaged',p)
end
if amount~=entry.health or life~=entry.life then
local lo,hi=records:u32(at+R.lastCreditor),records:u32(at+R.lastCreditor+4)
if want_death or want_damage then
local own,down=records:u32(at+R.lastOwner),records:u32(at+R.downOwner)
own,down=own~=0 and own or nil,down~=0 and down or nil
if own~=entry.owner then entry.owner,entry.owner_type=own,entity_type(own)end
if down~=entry.down_owner then entry.down_owner,entry.down_type=down,entity_type(down)end
end
if want_death then
local clo,chi=lo,hi
if clo==0 and chi==0 then clo,chi=records:u32(at+R.downCreditor),records:u32(at+R.downCreditor+4)end
entry.credit_lo,entry.credit_hi=clo,chi
entry.max_health=ext and ext:i32(index*H.extStride+H.extFields.maxHealth)or entry.max_health
end
if life>=2 and entry.life<2 then
if want_death then queue_death(entry,entry.credit_lo,entry.credit_hi,unit_position(entry.unit),'dead_state',nil)end
elseif life<2 and amount<entry.health and want_damage
and(math.max(amount,0)<math.max(entry.health,0)or(life==1 and entry.life==0))then
local p=entity_payload(entry)
local before,after=math.max(entry.health,0),math.max(amount,0)
p.damage,p.health=before-after,after
p.max_health=ext and ext:i32(index*H.extStride+H.extFields.maxHealth)or nil
p.entity.mh=p.max_health or entry.max_health
local attacker,local_attacker,peer=killer_of(lo,hi)
p.attacker,p.local_attacker,p.attacker_peer=attacker,local_attacker==true,peer
source_entity(p,'attacker',entry.owner,entry.owner_type)
p.downed=life==1
p.entity.pos=unit_position(entry.unit)
p.zones=zone_changes
queue('entity_damaged',p)
if zone_changes and want_zone then
local z={};for key,v in pairs(p)do z[key]=v end
queue('entity_zone_damaged',z)
end
end
entry.life,entry.health=life,amount
end
end
end
end
end
local c
for entity,entry in pairs(known)do
if entry.stamp~=hstamp then
known[entity]=nil;forget(entity)
if want_death and entry.life<2 and not hfirst then
if c==nil then c=corpses()or false end
local index=c and c.origins[entity]
local corpse=index and entry.unit and corpse_entity(c,index,entry.unit)
if corpse then queue_death(entry,entry.credit_lo or 0,entry.credit_hi or 0,unit_position(entry.unit),'corpse',corpse)end
end
end
end
hfirst=false
end)
local STAT={{'projectiles_fired','player_fired','shots'},{'dealt_kills','player_kill_credited','kills'},
{'projectiles_hit','player_hit','hits'},{'dealt_damage','player_damage_dealt','damage'}}
local sblock,slast,sentity=block(),nil,nil
local function stat_lookup(slots,cap,empty,mult,key,stride,value_offset)
if not slots or cap==0 or cap>65536 or bit.band(cap,cap-1)~=0 then return nil end
local start=mul32(key,mult)
for probe=0,cap-1 do
local b=rd(slots+((start+probe)%cap)*stride,8)
if not b then return nil end
local k=s_u32(b,0)
if k==key then return s_u32(b,value_offset)end
if k==empty then return false end
end
return false
end
local function stat_breakdown(player_entity,keys)
local score=ptr(world.game+T.score)
local m=score and rd(score+T.indexSlots,20)
if not m then return nil end
local index=stat_lookup(s_ptr(m,0),s_u32(m,T.indexCapacity-T.indexSlots),s_u32(m,T.indexEmpty-T.indexSlots),
s_u32(m,T.indexMultiplier-T.indexSlots),player_entity,8,4)
if not index or index>=T.maxPlayers then return nil end
local rec=rd(score+T.recordBase+index*T.recordStride,T.recordStride)
if not rec then return nil end
local want,r={}, {totals={},main={},sources={}}
for _,k in ipairs(keys)do
want[k]=true
local v=stat_lookup(s_ptr(rec,T.tableEntries),s_u32(rec,T.tableCapacity),s_u32(rec,T.tableEmpty),s_u32(rec,T.tableMultiplier),k,T.entryStride,T.entryValue)
if v==nil then return nil end
v=v and(v>=2147483648 and v-4294967296 or v)or 0
r.main[k],r.totals[k]=v,v
end
local sp=s_ptr(rec,T.sources)
if sp then
local b=fill(sblock,sp,T.sourceBlocks*T.sourceStride)
if not b then return nil end
for i=0,T.sourceBlocks-1 do
local base=i*T.sourceStride
local lo,hi=b:u32(base),b:u32(base+4)
if lo~=0 or hi~=0 then
local src
for e=0,T.sourceEntryCount-1 do
local at=base+T.sourceEntries+e*T.entryStride
local k=b:u32(at)
if k==0 then break end
if want[k]then
local v=b:i32(at+T.entryValue)
if not src then local t=hex64(lo,hi);src=r.sources[t]or{};r.sources[t]=src end
src[k]=(src[k]or 0)+v;r.totals[k]=r.totals[k]+v
end
end
end
end
end
return r
end
source('stats',{'player_fired','player_kill_credited','player_hit','player_damage_dealt'},0.1,function()
local me
for _,p in ipairs(players(false))do if p.is_local then me=p end end
if not me or not me.entity then slast=nil;return end
local K=T.keys
local keys={}
for _,s in ipairs(STAT)do if wanted(s[2])then keys[#keys+1]=K[s[1]]end end
if #keys==0 then slast=nil;return end
local now=stat_breakdown(me.entity,keys)
if not now then return end
local last=slast
local reset=sentity~=me.entity or not last
if not reset then for _,k in ipairs(keys)do if last.totals[k]==nil or now.totals[k]<last.totals[k]then reset=true end end end
if reset then sentity,slast=me.entity,now;return end
slast=now
for _,s in ipairs(STAT)do
local k=K[s[1]]
local added=now.totals[k]and now.totals[k]-last.totals[k]or 0
if added>0 then
local list={}
for t,values in pairs(now.sources)do
local before=last.sources[t]and last.sources[t][k]or 0
local inc=(values[k]or 0)-before
if inc>0 then list[#list+1]={type=t,name=source_name(t),[s[3]]=inc}end
end
table.sort(list,function(a,b)return a[s[3]]>b[s[3]]or(a[s[3]]==b[s[3]]and a.type<b.type)end)
queue(s[2],{player=player_snapshot(me),local_player=true,[s[3]]=added,total=now.totals[k],sources=list,
unattributed=math.max(0,now.main[k]-last.main[k])})
end
end
end)
local xwindow,xtypes,xepoch={},{},0
local NAMES={}
local function type_of(id)
if id==0 then return nil end
if xepoch~=Q.epoch then xtypes,xepoch={},Q.epoch end
local t=xtypes[id]
if t==nil then t=entity_type(id)or false;if t then xtypes[id]=t end end
return t or nil
end
source('explosions',{'explosion'},0,function()
local queue_ptr=ptr(world.game+X.queue)
local hd=queue_ptr and rd(queue_ptr+X.count,8)
if not hd then return end
local count,kicked=s_u32(hd,0),s_u32(hd,4)
if count>X.capacity or kicked>X.perFrame then return end
local n=count
local raw=n>0 and rd(queue_ptr+X.entry,n*X.stride)or''
if n>0 and not raw then return end
local prev,cur=xwindow,{}
for i=0,n-1 do cur[i+1]=raw:sub(i*X.stride+1,(i+1)*X.stride)end
xwindow=cur
local carried=0
for shift=0,#prev-1 do
local len=#prev-shift
if len<=#cur then
local same=true
for i=1,len do if prev[shift+i]~=cur[i]then same=false;break end end
if same then carried=len;break end
end
end
local list=nil
for i=carried,#cur-1 do
local at=i*X.stride
local kind,src,own=s_u32(raw,at+X.entryType),s_u32(raw,at+X.entrySource),s_u32(raw,at+X.entryOwner)
local plo,phi=s_u32(raw,at+X.entryCreditor),s_u32(raw,at+X.entryCreditor+4)
local st,ot=type_of(src),type_of(own)
local p={name=NAMES[kind],position={_p=1,x=s_f32(raw,at),y=s_f32(raw,at+4),z=s_f32(raw,at+8)},observed='queue',
source_id=src~=0 and src or nil,source_type=st,source_name=st and source_name(st)or nil,
owner_id=own~=0 and own or nil,owner_type=ot,owner_name=ot and source_name(ot)or nil,local_player=false}
if plo~=0 or phi~=0 then
p.creditor_peer=hex64(plo,phi)
list=list or players(false)
for _,pl in ipairs(list)do
if pl.peer==p.creditor_peer then p.player=player_snapshot(pl);p.local_player=pl.is_local==true end
end
end
queue('explosion',p)
end
end)
local hknown,hstamp2,hepoch={},0,0
local dp,di,dr=block(),block(),block()
source('bug_holes',{'bughole_destroyed'},0.25,function()
if hepoch~=Q.epoch then hknown,hepoch={},Q.epoch end
local manager,dworld=ptr(world.game+D.global),ptr(world.game+D.world)
if not manager or not dworld then return end
local count=u32(manager+D.count)
if not count or count>D.maxInstances then return end
if count==0 then return end
local pointers,indices=fill(dp,manager+D.descriptors,count*8),fill(di,manager+D.worldIndex,count*4)
if not pointers or not indices then return end
hstamp2=hstamp2+1
local first,last
for i=0,count-1 do
local pointer,index=pointers:ptr(i*8),indices:i32(i*4)
if pointer and index>=0 then
local item=hknown[pointer]
if not item or item.index~=index then
local b=rd(pointer,H.descriptor.size)
if b then
local resource=hex64(s_u32(b,H.descriptor.type),s_u32(b,H.descriptor.type+4))
item={index=index,kind=D.holes[resource],resource=resource,entity=s_u32(b,H.descriptor.entity),
unit=s_u32(b,H.descriptor.unit),owned=s_u32(b,H.descriptor.flags)%2==1}
else item=nil end
hknown[pointer]=item
end
if item then
item.stamp=hstamp2
if item.kind then
if not first or index<first then first=index end
if not last or index>last then last=index end
end
end
end
end
for k,item in pairs(hknown)do if item.stamp~=hstamp2 then hknown[k]=nil end end
if not first then return end
local recs=fill(dr,dworld+D.records+first*D.stride,(last-first+1)*D.stride)
if not recs then return end
for k,item in pairs(hknown)do
if item.kind then
local off=(item.index-first)*D.stride
local unit,stage,registered=recs:u32(off+D.unit),recs:u8(off+D.stage),recs:u8(off+D.flags)%2==1
if unit~=item.unit or not registered then hknown[k]=nil
else
if item.stage==0 and stage>0 then
queue('bughole_destroyed',{hole=item.kind,name='bug_spawner_'..item.kind,bile_titan=item.kind=='bile_titan',
entity_id=item.entity,type=item.resource,unit_id=item.unit,level=stage,
position=unit_position(item.unit,true),owned=item.owned})
end
item.stage=stage
end
end
end
end)
local verified=false
local function close(a,b)return type(a)=='number'and type(b)=='number'and math.abs(a-b)<=1e-3+math.abs(b)*1e-5 end
local function verify_explosions()
local matched,total,taken,names=0,0,{},{}
for id,e in pairs(EXPLOSIONS.explosions)do
local v=e.values
if type(e.type)=='number'and type(v)=='table'then
total=total+1
for shift=0,2 do
local kind=e.type+shift
if kind>0 and kind<X.typeBound and not taken[kind]then
local record=ptr(world.game+X.settingsTable+kind*8)
local b=record and rd(record,84)
if b and s_u32(b,0)==kind and close(s_f32(b,16),v[1])and close(s_f32(b,20),v[2])and close(s_f32(b,24),v[3])
and s_u32(b,80)==v[4]then
names[kind]=id;taken[kind]=true;matched=matched+1;break
end
end
end
end
end
if total==0 or matched<total*0.6 then return false,matched,total end
NAMES=names;verified=true
return true,matched,total
end
local log=function()end
function O.setup(roots,catalog,explosions,logger)
ROOTS,CATALOG,EXPLOSIONS=roots,catalog,explosions
H,P,A,S,E,T,C,X,EN,D=roots.health,roots.players,roots.playerAvatars,roots.state,roots.engine,roots.stats,
roots.corpses,roots.explosion,roots.entities,roots.destruction
log=logger or log
end
function O.attach(bridge)
if not host then host={memory=bridge.memory,modules=bridge.modules}end
end
function O.want(names)
local w={}
for name in tostring(names or''):gmatch('[%w_]+')do w[name]=true end
Q.wanted=w
end
local verify_at=0
function O.tick(dt,now_ms)
clock=now_ms/1000
Q.now=Q.now+dt;Q.frame=Q.frame+1
if not open()then
for _,s in ipairs(SRC)do if needed(s)then s.status,s.reason='retry',build_reason end end
return
end
if not verified and Q.now>=verify_at then
verify_at=Q.now+3
local ok,done,matched,total=pcall(verify_explosions)
if ok and done then log(string.format('explosion names verified on this build: %d/%d',matched,total))end
end
for _,s in ipairs(SRC)do
if needed(s)then
if Q.now>=s.next then
s.next=Q.now+s.interval
local ok,why=pcall(s.poll)
if ok then s.failures=0;s.status,s.reason='active',nil
else
s.failures=s.failures+1
if s.failures<=3 then log('source '..s.name..' failed: '..tostring(why))end
if s.failures>=30 then s.status,s.reason='unavailable',tostring(why)end
end
end
else s.status='idle' end
end
end
function O.drain(limit)
local n=math.min(Q.n,limit)
local batch,rest
if n>0 then
batch={}
for i=1,n do batch[i]=Q.queue[i]end
rest={}
for i=n+1,Q.n do rest[#rest+1]=Q.queue[i]end
Q.queue,Q.n=rest,#rest
end
if #Q.after>0 and Q.n==0 then for _,fn in ipairs(Q.after)do pcall(fn)end;Q.after={} end
local gone=nil
if Q.ng>0 then gone=Q.gone;Q.gone,Q.ng={},0 end
return batch,gone
end
function O.state()return Q.epoch,Q.in_mission,Q.now end
function O.status()
local out={}
for _,s in ipairs(SRC)do
for _,e in ipairs(s.events)do
out[e]={status=Q.wanted[e]and s.status or'idle',reason=s.reason,
subscribers=Q.wanted[e]and 1 or 0}
end
end
return out
end
function O.read_stats()return stats.reads,stats.failures,stats.queries,stats.invalidations end
O.invalidate=invalidate
function O.api()
return {open=open,rd=rd,u32=u32,ptr=ptr,s_u32=s_u32,s_ptr=s_ptr,s_f32=s_f32,hex64=hex64,map_value=map_value,
players=players,local_peer=local_peer,network_entity=network_entity,unit_position=unit_position,
game_state=game_state,entity_type=entity_type,identity=identity,check=check,world=function()return world end}
end
return O
]==],
    hdh_player = [==[
local ffi=ffi
local P={}
local E,R,api,WS,SA
local opts={getters=true}
local fns={}
local CATEGORY={[1]={0x00,'primary'},[2]={0x04,'secondary'},[3]={0x08,'support'},[4]={0x10,'held_item'},
[5]={0x10,'held_item'},[6]={0x0C,'slot_0c'}}
local SLOT_NAME={[0x00]='primary',[0x04]='secondary',[0x08]='support',[0x0C]='slot_0c',[0x10]='held_item'}
local function held_slot(I,category)
local hs=I.heldSlot
if type(hs)=='table'then
local off=hs[tostring(category)]
if type(off)~='number'or off<0 or off+4>I.rowStride then return nil end
return off,SLOT_NAME[off]or string.format('slot_%02x',off)
end
local c=CATEGORY[category]
if c then return c[1],c[2]end
end
local LIFE={[0]='alive',[1]='downed'}
local stats={getter_calls=0,getter_failures=0}
function P.setup(events,profile)
E,R=events,profile.player
WS=R.weaponState
SA=R.squadAmmo
local okSA=type(SA)=='table'and type(SA.weapons)=='table'and type(SA.magazine)=='table'and type(SA.rounds)=='table'
and type(SA.modifier)=='table'
if not okSA then SA=nil end
api=E.api()
end
function P.configure(o)
if type(o)=='table'then for k,v in pairs(o)do opts[k]=v end end
end
local function f32(a)local b=a and api.rd(a,4);return b and api.s_f32(b,0)or nil end
local function sane(v)if type(v)=='number'and v>=0 and v<100000 then return v end return nil end
local function fn(rva)
local f=fns[rva]
if f==nil then
local w=api.world()
if not w then return nil end
f=ffi.cast('uint32_t (*)(uint64_t, uint32_t)',ffi.cast('uintptr_t',w.game+rva))
fns[rva]=f
end
return f
end
local function getter(rva,manager,entity)
if not opts.getters or not rva or not manager or not entity or entity==0 then return nil end
local f=fn(rva)
if not f then return nil end
stats.getter_calls=stats.getter_calls+1
local ok,v=pcall(f,manager,entity)
if not ok then stats.getter_failures=stats.getter_failures+1;return nil end
return sane(tonumber(v))
end
function P.health(entity)
if not entity or entity==0 then return nil end
local w=api.world();if not w then return nil end
local H=R.health
local m=api.ptr(w.game+H.global);if not m then return nil end
local index=api.map_value(m+H.table,entity)
if not index or index>=0x100000 then return nil end
local d=api.ptr(m+H.table+H.records)
local desc=d and api.ptr(d+8*index)
if not desc or api.u32(desc+H.recordEntity)~=entity then return nil end
local rows,ext=api.ptr(m+H.table+H.rows),api.ptr(m+H.table+H.ext)
if not rows or not ext then return nil end
local row=rows+H.stride*index
local cur,max,life=api.u32(row+H.current),api.u32(ext+H.extStride*index+H.max),api.u32(row+H.life)
if not cur or not max or not life or max==0 or max>=1000000 then return nil end
if cur>=0x80000000 then cur=0 end
return math.min(cur,max),max,life,api.u32(desc+H.recordUnit)
end
function P.name_of(peer_lo,peer_hi)
local w=api.world();if not w then return nil end
local N=R.names
local t=api.ptr(w.game+N.global);if not t then return nil end
for i=0,N.count-1 do
local e=t+N.stride*i
if api.u32(e+N.peer)==peer_lo and api.u32(e+N.peer+4)==peer_hi then
local raw=api.rd(e+N.name,N.nameMax);if not raw then return nil end
local z=raw:find('\0',1,true)
local nm=z and raw:sub(1,z-1)or raw
return nm~=''and nm or nil
end
end
end
local function mv(base,key)
local v=base and key and api.map_value(base,key)
if v and v~=0xFFFFFFFF and v<0x1000000 then return v end
end
local function hash_mod(lo,hi,n)return((hi%n)*(4294967296%n)+lo%n)%n end
local function settings_desc(w,mgr,cfg,entity,d)
local k=mv(mgr+cfg.map,entity)
if k then local rows=api.ptr(mgr+cfg.rows);return rows and rows+k*cfg.stride end
local key=d and api.rd(d,12)
if not key or api.s_u32(key,8)~=entity or not WS then return nil end
local lo,hi=api.s_u32(key,0),api.s_u32(key,4)
local W=api.ptr(w.game+WS.world)
local T=W and api.ptr(W+cfg.registry)
if not T then return nil end
local n=cfg.buckets
if type(n)~='number'or n<1 or n>4096 then return nil end
local i=hash_mod(lo,hi,n)
for _=1,n do
local e=api.rd(T+16*i,12)
if not e then return nil end
local elo,ehi=api.s_u32(e,0),api.s_u32(e,4)
if elo==lo and ehi==hi then return T+cfg.base+api.s_u32(e,8)*cfg.stride end
if elo==0 and ehi==0 then return nil end
i=(i+1)%n
end
end
local function settings(w,mgr,C,entity,refIndex)
local refs=api.ptr(mgr+C.refs)
return settings_desc(w,mgr,C.cfg,entity,refs and api.ptr(refs+8*refIndex))
end
local function f32ok(x)if type(x)=='number'and x==x and x>-1e9 and x<1e9 then return x end end
local function copy(t)if type(t)~='table'then return t end local o={};for k,v in pairs(t)do o[k]=v end return o end
local AMMO_TYPE={[9]='heat',[7]='magazine',[8]='rounds'}
function P.weapon_state(weapon)
local w=api.world()
if not w or not WS or not weapon or weapon==0 or weapon==0xFFFFFFFF then return nil end
local out={}
local wm=api.ptr(w.game+R.weapons.global)
local wi=wm and mv(wm+R.weapons.table,weapon)
local frows=wi and api.ptr(wm+WS.flags.rows)
local flags=frows and api.u32(frows+wi*WS.flags.stride)
if flags then
for _,b in ipairs({9,7,8})do if math.floor(flags/2^b)%2==1 then out.ammo_type=AMMO_TYPE[b];break end end
end
local H=WS.heat
local hm=api.ptr(w.game+H.global)
local hi=hm and mv(hm+H.map,weapon)
if hi then
local sy,lc=api.ptr(hm+H.sync),api.ptr(hm+H.display)
local sb=sy and api.rd(sy+hi*H.syncStride,H.syncStride)
local lb=lc and api.rd(lc+hi*H.displayStride,H.displayStride)
local S=settings(w,hm,H,weapon,hi)
local sbuf=S and api.rd(S,H.s.base+4)
if sb then
local h={value=f32ok(api.s_f32(sb,H.f.heat)),sinks=api.s_u32(sb,H.f.sinks),locked=sb:byte(H.f.locked+1)~=0}
if lb then
h.temperature=f32ok(api.s_f32(lb,H.f.temperature))
h.charge=f32ok(api.s_f32(lb,H.f.charge));h.charging=lb:byte(H.f.charging+1)~=0
end
if sbuf then
h.max,h.overheat,h.warn=f32ok(api.s_f32(sbuf,H.s.max)),f32ok(api.s_f32(sbuf,H.s.overheat)),f32ok(api.s_f32(sbuf,H.s.warn))
h.unlock=f32ok(api.s_f32(sbuf,H.s.unlock))
if h.value and h.max and h.max>0 then h.frac=math.max(0,math.min(1,h.value/h.max))end
end
out.heat=h
end
end
local RL=WS.reload
local rm=api.ptr(w.game+RL.global)
local ri=rm and mv(rm+RL.map,weapon)
if ri then
local S=settings(w,rm,RL,weapon,ri)
local sb=S and api.rd(S,RL.s.backpackFed+1)
local ab=sb and api.s_u32(sb,RL.s.ability)
if sb then out.backpack_fed=sb:byte(RL.s.backpackFed+1)~=0 end
local ph=api.ptr(rm+RL.phase)
local r={active=ab and false or nil,phase=ph and api.u32(ph+4*ri)or nil}
local Wd=api.ptr(w.game+WS.wield.global)
local wi2=Wd and mv(Wd+WS.wield.map,weapon)
local wrows=wi2 and api.ptr(Wd+WS.wield.rows)
local wielder=wrows and api.u32(wrows+4*wi2)
local A=WS.ability
local am=wielder and wielder~=0 and api.ptr(w.game+A.global)
local ai=am and mv(am+A.map,wielder)
local arows=ai and api.ptr(am+A.rows)
local ar=arows and api.rd(arows+ai*A.stride,A.f.active+1)
if ar and ab and ab~=0 and ar:byte(A.f.active+1)~=0 and api.s_u32(ar,A.f.id)==ab then
r.active,r.elapsed,r.speed=true,f32ok(api.s_f32(ar,A.f.elapsed)),f32ok(api.s_f32(ar,A.f.speed))
end
out.reload=r
end
local CH=WS.charge
local cm=api.ptr(w.game+CH.global)
local ci=cm and mv(cm+CH.map,weapon)
local crows=ci and api.ptr(cm+CH.rows)
if crows then out.charge=f32ok(f32(crows+ci*CH.stride))end
return out
end
function P.backpack(w,entity)
if not WS or not entity or entity==0 or entity==0xFFFFFFFF then return nil end
local none=api.u32(w.game+WS.noEntity)
if none and entity==none then return nil end
local out={entity=entity}
local Dp=WS.deposit
local dm=api.ptr(w.game+Dp.global)
local di=dm and mv(dm+Dp.map,entity)
if di then
local rows=api.ptr(dm+Dp.rows)
out.count=rows and sane(api.u32(rows+di*Dp.stride))
local S=settings(w,dm,Dp,entity,di)
out.max=S and sane(api.u32(S+Dp.s.max))
end
return out
end
local FL_MAG,FL_ROUNDS,FL_HEAT=0x80,0x100,0x200
local U32=4294967296
local function bitset(v,b)return math.floor(v/b)%2==1 end
local F32=ffi.new('float[1]')
local function tof32(x)F32[0]=x;return tonumber(F32[0])end
local function trunc(x)if not f32ok(x)then return nil end return x>=0 and math.floor(x)or math.ceil(x)end
local function mulu32(a,b)local lo=b%65536;local hi=(b-lo)/65536;return(a*lo+((a*hi)%65536)*65536)%U32 end
local function scaled(f,base)
if type(f)~='number'or type(base)~='number'then return nil end
local x=tof32(f*10000)
if x~=x then return nil end
x=x>=0 and tof32(x+0.5)or tof32(x-0.5)
if x~=x or x>=2147483648 or x<-2147483648 then return nil end
local k=x>=0 and math.floor(x)or math.ceil(x)
if k<0 then k=k+U32 end
return math.floor(((mulu32(base,k)+9999)%U32)/10000)
end
local MAG_STAT_MAX_IDS=7
local function f12(w,weapon)
local MO=SA.modifier
local C=api.ptr(w.game+MO.global)
local c=C and mv(C+MO.map,weapon)
if not c then return 1.0 end
local rows=api.ptr(C+MO.rows)
local b=rows and api.rd(rows+c*MO.stride,MO.stride)
if not b then return nil end
local n=api.s_u32(b,MO.count)
if n>MAG_STAT_MAX_IDS then return nil end
for k=0,n-1 do
local id=api.s_u32(b,MO.ids+4*k)
if id==0 then break end
if id==MO.magStat then
if MO.values+4*k+4>MO.stride then return nil end
return f32ok(api.s_f32(b,MO.values+4*k))
end
end
return 1.0
end
local function backpack_fed(w,weapon)
local RL=WS and WS.reload
local rm=RL and api.ptr(w.game+RL.global)
local ri=rm and mv(rm+RL.map,weapon)
local S=ri and settings(w,rm,RL,weapon,ri)
local b=S and api.rd(S+RL.s.backpackFed,1)
return b~=nil and b:byte()~=0
end
local function magazine(w,weapon,d,out)
local MG=SA.magazine
local m=api.ptr(w.game+MG.global)
local i=m and mv(m+MG.map,weapon)
local sy=i and api.ptr(m+MG.sync)
local sb=sy and api.rd(sy+i*MG.syncStride,MG.syncStride)
if not sb then return nil end
out.rounds,out.mags=api.s_u32(sb,MG.f.rounds),api.s_u32(sb,MG.f.mags)
local S=settings_desc(w,m,MG.cfg,weapon,d)
local s=S and api.rd(S,math.max(MG.s.capacity,MG.s.magsMax,MG.s.chambered)+4)
if s then
out.capacity=api.s_u32(s,MG.s.capacity)
out.chambered=s:byte(MG.s.chambered+1)~=0
if out.chambered and sb:byte(MG.f.chamber+1)==0 then out.rounds=out.rounds+1 end
local f=f12(w,weapon)
out.mags_max=f and scaled(f,api.s_u32(s,MG.s.magsMax))
end
return out
end
local function rounds(w,weapon,d,out)
local RD=SA.rounds
local r=api.ptr(w.game+RD.global)
local i=r and mv(r+RD.map,weapon)
local sy=i and api.ptr(r+RD.sync)
local sb=sy and api.rd(sy+i*RD.syncStride,RD.syncStride)
if not sb then return nil end
local t,a,b=api.s_u32(sb,RD.f.ammoType),api.s_u32(sb,RD.f.roundsA),api.s_u32(sb,RD.f.roundsB)
out.mags=api.s_u32(sb,RD.f.mags)
local S=settings_desc(w,r,RD.cfg,weapon,d)
local hi=math.max(RD.s.typeA,RD.s.typeB,RD.s.capA,RD.s.capB,RD.s.capA2,RD.s.capB2,RD.s.magsMax,RD.s.magsStep,RD.s.chambered or 0)
local s=S and api.rd(S,hi+4)
local shared=false
if s then
local ca,cb=api.s_f32(s,RD.s.capA),api.s_f32(s,RD.s.capB)
local a2,b2=trunc(api.s_f32(s,RD.s.capA2))or 0,trunc(api.s_f32(s,RD.s.capB2))or 0
local pa,pb=a2~=0 and a2 or trunc(ca)or 0,b2~=0 and b2 or trunc(cb)or 0
shared=api.s_u32(s,RD.s.typeA)==api.s_u32(s,RD.s.typeB)and pa~=0 and pb~=0
if shared then out.capacity=f32ok(ca)and f32ok(cb)and trunc(tof32(ca+cb))or nil
elseif t==0 then out.capacity=trunc(ca)elseif t==1 then out.capacity=trunc(cb)end
local f=f12(w,weapon)
local x=f and scaled(f,api.s_u32(s,RD.s.magsMax))
local step=api.s_u32(s,RD.s.magsStep)
if x and step>0 then local c=(step-1+x)%U32;out.mags_max=c-c%step end
end
if shared then out.rounds=(a+b)%U32 elseif t==0 then out.rounds=a elseif t==1 then out.rounds=b end
if s then out.shared_pool=shared end
if out.rounds and s and RD.f.chamber and RD.s.chambered then
out.chambered=s:byte(RD.s.chambered+1)~=0
if out.chambered and sb:byte(RD.f.chamber+1)==0 then out.rounds=out.rounds+1 end
end
return out
end
local function heat(w,weapon,d,out)
local H=WS and WS.heat
local hm=H and api.ptr(w.game+H.global)
local i=hm and mv(hm+H.map,weapon)
local sy=i and api.ptr(hm+H.sync)
local sb=sy and api.rd(sy+i*H.syncStride,H.syncStride)
if not sb then return nil end
local v=f32ok(api.s_f32(sb,H.f.heat))
local hh={value=v,sinks=api.s_u32(sb,H.f.sinks),locked=sb:byte(H.f.locked+1)~=0}
out.rounds=v and math.floor(v)or nil
out.mags=hh.sinks
local hr=H.refs and api.ptr(hm+H.refs)
local hd=hr and api.ptr(hr+8*i)
local S=settings_desc(w,hm,H.cfg,weapon,hd)or(d and d~=hd and settings_desc(w,hm,H.cfg,weapon,d))
local smax=SA.heat and SA.heat.sinksMax
local s=S and api.rd(S,math.max(H.s.max,smax or 0)+4)
if s then
hh.max=f32ok(api.s_f32(s,H.s.max))
out.capacity=hh.max and math.floor(hh.max)or nil
if smax then
local f=f12(w,weapon)
hh.sinks_max=f and scaled(f,api.s_u32(s,smax))
out.mags_max=hh.sinks_max
end
end
out.heat=hh
return out
end
function P.ammo(weapon,deposit)
local w=api.world()
if not SA or not w or not weapon or weapon==0 or weapon==0xFFFFFFFF then return nil end
local WP=SA.weapons
local wm=api.ptr(w.game+R.weapons.global)
local wi=wm and mv(wm+R.weapons.table,weapon)
local frows=wi and api.ptr(wm+WP.flags)
local flags=frows and api.u32(frows+wi*WP.flagStride)
if not flags then return nil end
local refs=api.ptr(wm+WP.refs)
local d=refs and api.ptr(refs+8*wi)
local out
if bitset(flags,FL_HEAT)then out=heat(w,weapon,d,{ammo_type='heat'})
elseif bitset(flags,FL_MAG)then out=magazine(w,weapon,d,{ammo_type='magazine'})
elseif bitset(flags,FL_ROUNDS)then out=rounds(w,weapon,d,{ammo_type='rounds'})
else return nil end
if not out then return nil end
if deposit and deposit.count and out.mags and backpack_fed(w,weapon)then
out.mags_backpack=deposit.count
out.mags=out.mags+deposit.count
if out.mags_max then out.mags_max=deposit.max and out.mags_max+deposit.max or nil end
end
out.rounds,out.capacity,out.mags,out.mags_max=sane(out.rounds),sane(out.capacity),sane(out.mags),sane(out.mags_max)
if out.heat then out.heat.sinks,out.heat.sinks_max=sane(out.heat.sinks),sane(out.heat.sinks_max)end
return out
end
local AMMO_FIELDS={'rounds','capacity','mags','mags_max','mags_backpack','chambered','shared_pool'}
local function put_ammo(t,a)
if not a then return end
for _,k in ipairs(AMMO_FIELDS)do t[k]=a[k]end
t.ammo_type=t.ammo_type or a.ammo_type
if a.heat then
if type(t.heat)=='table'then t.heat.sinks_max=a.heat.sinks_max
else t.heat=copy(a.heat)end
end
end
function P.inventory(entity,with_ammo,with_state,with_getters)
local w=api.world();if not w then return nil end
local I=R.inventory
local inv=api.ptr(w.game+I.global);if not inv then return nil end
local index=api.map_value(inv+I.table,entity)
if not index or index>=0x100000 then return nil end
local rows,sync=api.ptr(inv+I.rows),api.ptr(inv+I.sync)
if not rows then return nil end
local row=rows+I.rowStride*index
local b=api.rd(row,I.rowStride);if not b then return nil end
local out={weapons={primary=api.s_u32(b,0),secondary=api.s_u32(b,4),support=api.s_u32(b,8)}}
for k,v in pairs(out.weapons)do if v==0 or v==0xFFFFFFFF then out.weapons[k]=nil end end
out.loadout={}
for k,v in pairs(out.weapons)do out.loadout[k]={slot=k,entity=v} end
if sync then
out.grenades,out.stims=sane(api.u32(sync+I.syncStride*index+I.grenades)),sane(api.u32(sync+I.syncStride*index+I.stims))
end
local category=api.s_u32(b,I.category)
local O=I.override
local d20=O and api.ptr(w.game+O.global)
local oi=d20 and api.map_value(d20+O.map,entity)
if oi and oi~=0xFFFFFFFF and oi<0x10000 then
local desc=api.ptr(d20+O.descriptors+8*oi)
local flag=desc and api.rd(desc+O.flag,1)
if flag and flag:byte()%2==1 then
local v=api.u32(d20+O.stride*oi+O.category)
if v then category=v end
end
end
local off,slot=held_slot(I,category)
if off then
local id=api.s_u32(b,off)
out.held={category=category,slot=slot,entity=(id~=0 and id~=0xFFFFFFFF)and id or nil}
for _,t in pairs(out.loadout)do t.held=out.held.entity~=nil and t.entity==out.held.entity end
end
if with_state and WS then
for _,t in pairs(out.loadout)do
local st=P.weapon_state(t.entity)
if st then for k,v in pairs(st)do t[k]=v end end
end
local h=out.held
if h and h.entity then
local same
for _,t in pairs(out.loadout)do if t.entity==h.entity then same=t end end
local st=same and {ammo_type=same.ammo_type,heat=copy(same.heat),reload=copy(same.reload),charge=same.charge,
backpack_fed=same.backpack_fed} or P.weapon_state(h.entity)
if st then for k,v in pairs(st)do h[k]=v end end
end
out.backpack=P.backpack(w,api.s_u32(b,WS.backpackSlot))
end
if with_ammo and SA then
if with_getters then
local G=R.getters
out.grenades_max=getter(G.grenades_max,inv,entity)
out.stims_max=getter(G.stims_max,inv,entity)
end
local bp=out.backpack
if not with_state and WS then
bp=P.backpack(w,api.s_u32(b,WS.backpackSlot))
if bp and bp.count then out.backpack=bp else bp=nil end
end
local dep=bp and bp.count and {count=bp.count,max=bp.max}or nil
local seen={}
for _,t in pairs(out.loadout)do
local a=P.ammo(t.entity,dep)
seen[t.entity]=a or false
put_ammo(t,a)
end
local h=out.held
if h and h.entity then
local a=seen[h.entity]
if a==nil then a=P.ammo(h.entity,dep)end
put_ammo(h,a or nil)
end
elseif with_ammo and with_getters then
local G=R.getters
out.grenades_max=getter(G.grenades_max,inv,entity)
out.stims_max=getter(G.stims_max,inv,entity)
local h=out.held
local wm=api.ptr(w.game+R.weapons.global)
local function ammo(t)
if t and t.entity and wm and api.map_value(wm+R.weapons.table,t.entity)then
t.rounds,t.capacity=getter(G.rounds,wm,t.entity),getter(G.capacity,wm,t.entity)
t.mags,t.mags_max=getter(G.mags,wm,t.entity),getter(G.mags_max,wm,t.entity)
end
end
for _,t in pairs(out.loadout)do ammo(t)end
if h and h.entity then
local same
for _,t in pairs(out.loadout)do if t.entity==h.entity then same=t end end
if same then h.rounds,h.capacity,h.mags,h.mags_max=same.rounds,same.capacity,same.mags,same.mags_max else ammo(h)end
end
end
return out
end
local function describe(p,detail,with_ammo,squad)
local s={peer=p.peer,slot=p.slot,is_local=p.is_local,entity=p.avatar,player_entity=p.entity}
s.name=P.name_of(p.peer_lo,p.peer_hi)
if p.avatar then
local cur,max,life,unit=P.health(p.avatar)
if cur then
s.health,s.health_max,s.life=cur,max,LIFE[life]or'dead'
s.health_frac=max>0 and cur/max or 0
s.alive=life<2
s.unit=unit
s.position=unit and api.unit_position(unit)or nil
end
if detail then
local mine=with_ammo and p.is_local
local inv=P.inventory(p.avatar,with_ammo or(squad and SA~=nil),mine,mine)
if inv then
s.weapons,s.weapon,s.loadout=inv.weapons,inv.held,inv.loadout
s.backpack=inv.backpack
s.grenades,s.grenades_max,s.stims,s.stims_max=inv.grenades,inv.grenades_max,inv.stims,inv.stims_max
end
end
end
return s
end
function P.read(want)
if not api.world()then return nil end
local list=api.players(true)
local me,all=nil,nil
if want.player then
for _,p in ipairs(list)do if p.is_local then me=describe(p,true,want.ammo==true,false)end end
end
if want.players then
all={}
for _,p in ipairs(list)do all[#all+1]=describe(p,want.players_detail==true,false,true)end
end
return me,all
end
function P.stats()return stats.getter_calls,stats.getter_failures end
function P._test_getter(rva,f)fns[rva]=f end
return P
]==],
    hdh_tactical = [==[
local T={}
local api,S,B,A,EV,PL,O
local NAMES={}
local ARROWS={'up','right','down','left'}
local function finite(x)return type(x)=='number'and x==x and x>-1e6 and x<1e6 end
local function u64s(b,o)return api.s_u32(b,o)+api.s_u32(b,o+4)*4294967296 end
local function vec(addr)
local b=addr and api.rd(addr,12)
if not b then return nil end
local x,y,z=api.s_f32(b,0),api.s_f32(b,4),api.s_f32(b,8)
if not(finite(x)and finite(y)and finite(z))then return nil end
return {_p=1,x=x,y=y,z=z}
end
local function f32(addr)local b=addr and api.rd(addr,4);return b and api.s_f32(b,0)or nil end
local function dist(a,b)
if not a or not b then return nil end
local dx,dy,dz=a.x-b.x,a.y-b.y,a.z-b.z
return math.sqrt(dx*dx+dy*dy+dz*dz)
end
function T.setup(events,profile,player)
api=events.api()
S,B,A,EV,PL=profile.player.stratagems,profile.player.balls,profile.player.aim,profile.events,player
if not(S and B and A and profile.player.inventory and profile.player.inventory.override)then return false end
O=profile.player.inventory.override
NAMES={}
for k,v in pairs(S.names or{})do NAMES[tonumber(k)]=v end
return true
end
local function now_us(w)
local c=api.ptr(w.game+S.clock)
local b=c and api.rd(c+S.clockNow,8)
return b and u64s(b,0)or nil
end
local dcache={}
local function descriptor(w,t)
if type(t)~='number'or t<1 or t>=S.descriptorCount then return nil end
local c=dcache[t]
if c~=nil then return c or nil end
local d=api.ptr(w.game+S.descriptors+8*t)
if not d then return nil end
local D=S.descriptor
local b=api.rd(d,0x98)
if not b then return nil end
local uses=api.s_u32(b,D.uses)
local info={type=t,name=NAMES[t],id=api.s_u32(b,D.id),uses=uses~=0xFFFFFFFF and uses or nil,unlimited=uses==0xFFFFFFFF,
call_in=api.s_f32(b,D.callIn),cooldown=api.s_f32(b,D.cooldown),shared=api.s_u32(b,D.cooldownType)~=0,
category=api.s_u32(b,D.category),selectable=math.floor(b:byte(D.flags1+1)/2)%2==1,code={}}
local n,codes=api.s_u32(b,D.codeCount),api.s_ptr(b,D.codes)
if codes and n>0 and n<=16 then
local cb=api.rd(codes,4*n)
if cb then for i=0,n-1 do local v=api.s_u32(cb,4*i);info.code[i+1]=ARROWS[v]or v end end
end
if not finite(info.call_in)then info.call_in=nil end
if not finite(info.cooldown)then info.cooldown=nil end
dcache[t]=info
return info
end
function T.catalog()
local w=api.world();if not w then return nil end
local out={}
for t=1,S.descriptorCount-1 do
local d=descriptor(w,t)
if d then out[#out+1]=d end
end
return #out>0 and out or nil
end
local function records(w)
local ph=api.ptr(w.game+S.history)
if not ph then return nil end
local n=api.u32(ph+S.recordCount)
if not n or n>S.maxRecords then return nil end
return ph,n
end
local function pool_uses(ph,t)
local b=api.rd(ph+S.poolUses-4,8*S.poolCount)
if not b then return nil end
for k=0,S.poolCount-1 do if api.s_u32(b,8*k)==t then return api.s_u32(b,8*k+4)end end
end
local function reinforce_end(w)
local m=api.ptr(w.game+EV.state.gameMode)
if not m or api.u32(m+S.reinforceActive)==0 then return 0 end
local b=api.rd(m+S.reinforceCooldown,8)
return b and u64s(b,0)or 0
end
local function entries(rec)
local n=api.u32(rec+S.count)
if not n or n>S.maxEntries then return nil end
local b=n>0 and api.rd(rec+S.entries,n*S.entryStride)or''
if n>0 and not b then return nil end
local list={}
for i=0,n-1 do
local o=i*S.entryStride
list[i+1]={type=api.s_u32(b,o+S.type),uses=api.s_u32(b,o+S.uses),granted=b:byte(o+S.granted+1)~=0,
last=u64s(b,o+S.lastUsed),cd_end=u64s(b,o+S.cooldownEnd),arrival=u64s(b,o+S.arrival)}
end
return list
end
local function entry_view(w,ph,e,now,reinf)
local d=descriptor(w,e.type)
local uses=e.uses
if d and d.shared and not d.unlimited then uses=pool_uses(ph,e.type)or uses end
local cd_end=e.type==S.reinforceType and reinf or e.cd_end
local left=now and(cd_end>now and(cd_end-now)/1e6 or 0)or nil
local v={type=e.type,name=NAMES[e.type],id=d and d.id,granted=e.granted,loadout=not e.granted,
unlimited=uses==0xFFFFFFFF,uses=uses~=0xFFFFFFFF and uses or nil,uses_base=d and d.uses,
cooldown_left=left,cooldown_base=d and d.cooldown,call_in_base=d and d.call_in,shared=d and d.shared or false}
if left then v.ready=(v.unlimited or(v.uses or 0)>0)and left==0 end
if e.arrival>0 and e.cd_end>e.arrival then v.last_cooldown=(e.cd_end-e.arrival)/1e6 end
if e.last>0 and e.arrival>e.last then v.last_call_in=(e.arrival-e.last)/1e6 end
return v
end
function T.squad()
local w=api.world();if not w then return nil end
local ph,n=records(w);if not ph then return nil end
local now,reinf=now_us(w),reinforce_end(w)
local out={}
for _,p in ipairs(api.players(true))do
local s={peer=p.peer,slot=p.slot,is_local=p.is_local,entity=p.avatar,name=PL.name_of(p.peer_lo,p.peer_hi)}
for r=0,n-1 do
local rec=ph+r*S.recordStride
local b=api.rd(rec+S.peer,8)
if b and api.s_u32(b,0)==p.peer_lo and api.s_u32(b,4)==p.peer_hi then
local list=entries(rec)
if list then
s.stratagems={}
for i,e in ipairs(list)do s.stratagems[i]=entry_view(w,ph,e,now,reinf)end
end
break
end
end
out[#out+1]=s
end
return out
end
local balls,balls_epoch,balls_first={},nil,true
local used,used_first={},true
local function players_view()
local list={}
for _,p in ipairs(api.players(true))do
local unit=p.avatar and select(4,PL.health(p.avatar))
list[#list+1]={p=p,pos=unit and api.unit_position(unit)or nil}
end
return list
end
local function handle(p)return {_pl=1,peer=p.peer,slot=p.slot,is_local=p.is_local}end
local function poll_balls(w,emit,pl)
local m=api.ptr(w.game+B.global)
if not m then return end
local n,cap=api.u32(m+B.live),api.u32(m+B.capacity)
if not n or not cap or n>cap or cap>4096 then return end
local seen,complete={},true
if n>0 then
local dp,rows=api.ptr(m+B.descriptors),api.ptr(m+B.rows)
local pb,rb=dp and api.rd(dp,8*n),rows and api.rd(rows,B.rowStride*n)
if not pb or not rb then return end
for i=0,n-1 do
local d=api.s_ptr(pb,8*i)
local db=d and api.rd(d,B.descFlags+4)
if not db then complete=false end
if db then
local entity=api.s_u32(db,B.descEntity)
seen[entity]=true
if not balls[entity]then
balls[entity]=true
if not balls_first then
local o=i*B.rowStride
local t=api.s_u32(rb,o+B.index)
local function v3(off)
local x,y,z=api.s_f32(rb,o+off),api.s_f32(rb,o+off+4),api.s_f32(rb,o+off+8)
if finite(x)and finite(y)and finite(z)then return {_p=1,x=x,y=y,z=z}end
end
local dd=descriptor(w,t)
local e={stratagem=t,name=NAMES[t],id=dd and dd.id,shared=dd and dd.shared or false,entity_id=entity,
target=v3(B.target),beacon=v3(B.beacon),thrower_position=v3(B.thrower),
owned=db:byte(B.descFlags+1)%2==1,local_player=false}
pl=pl or players_view()
if e.owned then
for _,q in ipairs(pl)do if q.p.is_local then e.caller,e.caller_source,e.local_player=handle(q.p),'local',true end end
elseif e.thrower_position then
local best,bd
for _,q in ipairs(pl)do
local dd2=not q.p.is_local and dist(q.pos,e.thrower_position)
if dd2 and(not bd or dd2<bd)then best,bd=q,dd2 end
end
if best then e.caller,e.caller_source,e.caller_distance=handle(best.p),'nearest',bd end
end
emit('stratagem_called',e)
end
end
end
end
end
if complete then for k in pairs(balls)do if not seen[k]then balls[k]=nil end end end
balls_first=false
return pl
end
local function poll_used(w,emit,pl)
local ph,n=records(w);if not ph then return end
local changed={}
local current={}
for r=0,n-1 do
local rec=ph+r*S.recordStride
local b=api.rd(rec+S.peer,8)
local list=b and entries(rec)
if list then
local lo,hi=api.s_u32(b,0),api.s_u32(b,4)
for i,e in ipairs(list)do
local key=lo..':'..hi..':'..i..':'..e.type
local before=used[key]
current[key]={last=e.last,uses=e.uses}
if before and e.last>before.last and not used_first then
local c=changed[e.type]or{}
c[#c+1]={lo=lo,hi=hi,dropped=e.uses~=0xFFFFFFFF and before.uses~=0xFFFFFFFF and e.uses<before.uses,uses=e.uses}
changed[e.type]=c
end
end
end
end
used=current
used_first=false
if next(changed)==nil then return pl end
pl=pl or players_view()
local function find(lo,hi)for _,q in ipairs(pl)do if q.p.peer_lo==lo and q.p.peer_hi==hi then return q.p end end end
for t,list in pairs(changed)do
local d=descriptor(w,t)
local function one(c,exact)
local p=find(c.lo,c.hi)
emit('stratagem_used',{stratagem=t,name=NAMES[t],id=d and d.id,shared=d and d.shared or false,
player=p and handle(p)or nil,peer=api.hex64(c.lo,c.hi),local_player=p and p.is_local or false,
uses_left=c.uses~=0xFFFFFFFF and c.uses or nil,caller_exact=exact})
end
if d and d.shared then
local any=false
for _,c in ipairs(list)do if c.dropped then one(c,true);any=true end end
if not any then emit('stratagem_used',{stratagem=t,name=NAMES[t],id=d.id,shared=true,player=nil,local_player=false,caller_exact=false})end
else
for _,c in ipairs(list)do one(c,true)end
end
end
return pl
end
function T.tick(want,emit)
local w=api.world();if not w then return end
local epoch=select(1,EV._epoch and EV._epoch()or nil)
local pl
if want.stratagem_called then pl=poll_balls(w,emit,pl)else balls,balls_first={},true end
if want.stratagem_used then pl=poll_used(w,emit,pl)else used,used_first={},true end
end
function T.reset()balls,balls_first,used,used_first={},true,{},true end
function T.aim()
local w=api.world();if not w then return nil end
local me
for _,p in ipairs(api.players(true))do if p.is_local then me=p end end
if not me or not me.avatar then return nil end
local out={avatar=me.avatar}
local d20=api.ptr(w.game+O.global)
local slot=d20 and api.map_value(d20+O.map,me.avatar)
if slot and slot~=0xFFFFFFFF and slot<64 then
out.camera_point=vec(d20+A.cameraAim+slot*A.cameraAimStride)
local fb=api.rd(d20+A.flags+slot*O.stride,8)
if fb then
local lo,hi=api.s_u32(fb,0),api.s_u32(fb,4)
out.aiming=math.floor(lo/2^A.aimingBit)%2==1 and math.floor(hi/2^(A.blockBit-32))%2==0
end
local fr=api.rd(d20+A.frozen+slot*O.stride,1)
if fr then out.frozen=fr:byte()~=0 end
end
local W=EV.wielder
local ww=api.ptr(w.game+W.wielder)
local row=ww and api.map_value(ww+W.wielderHash,me.avatar)
local rows=row and row~=0xFFFFFFFF and api.ptr(ww+W.slots)
local weapon=rows and api.u32(rows+row*W.stride)
if weapon and weapon~=0 and weapon~=0xFFFFFFFF then
out.weapon=weapon
local wd=api.ptr(w.game+A.weaponData)
local wr=wd and api.map_value(wd+A.weaponDataMap,weapon)
local wrows=wr and wr~=0xFFFFFFFF and api.ptr(wd+A.weaponDataRows)
if wrows then
local base=wrows+wr*A.weaponDataStride
out.impact,out.target=vec(base+A.impact),vec(base+A.target)
end
end
local cam=api.ptr(w.game+A.camera)
if cam then
out.camera=vec(cam+A.cameraPos)
local f=vec(cam+A.cameraForward)
if f then out.forward={x=f.x,y=f.y,z=f.z}end
local sb=api.rd(cam+A.screen,12)
if sb then
local x,y,z=api.s_f32(sb,0),api.s_f32(sb,4),api.s_f32(sb,8)
if finite(x)and finite(y)then out.screen={x=x,y=y,depth=finite(z)and z or nil}end
end
end
out.distance=dist(out.impact,out.camera)
out.camera_distance=dist(out.camera_point,out.camera)
if out.camera_distance then out.camera_hit=out.camera_distance<999.5 end
return out
end
return T
]==],
    hdh_strikes = [==[
local ffi = ffi
local bit = require('bit')
local K, SD, EVX
local api
local M = {}
local NAMES = {
['82B4FBEBF0F9D41C'] = {'Exostorm', 'hazard'}, ['1FCE01BC5C92B368'] = {'Large Exostorm', 'hazard'},
['42EBF22EB01A4A39'] = {'Enemy Orbital', 'enemy'}, ['ADCDF389AC03EC4B'] = {'DSS Planetary Bombardment', 'hazard'},
['1C437B727105B7FD'] = {'Meteor Shower', 'hazard'}, ['2881D184E08BF120'] = {'Volcanic Activity', 'hazard'},
['978D6D813DC4CA69'] = {'Illumination Barrage', 'enemy'}, ['880807A3AE512F8F'] = {'Traitor Execution Barrage', 'hazard'},
['EF66B417EDC3B1D6'] = {'Orbital 380MM HE Barrage'}, ['05F3C83A91075766'] = {'Orbital Gas Strike'},
['2F257B91037AC421'] = {'Orbital Gatling Barrage'}, ['3D11A855D20B5B40'] = {'Orbital Illumination Flare'},
['A16AB4FF66AE6970'] = {'Orbital Napalm Barrage'}, ['C897C0D84448AB2C'] = {'Orbital Precision Strike'},
['75B131DC1DDC02D5'] = {'Orbital Airburst Strike'}, ['DA76A06325E692C9'] = {'Orbital Smoke Strike'},
['2D3BD00B1ED411B1'] = {'Orbital 120MM HE Barrage'}, ['55F3747B8C27AEF6'] = {'Orbital EMS Strike'},
['CB7F154719F331EC'] = {'Orbital Walking Barrage'}, ['08D58CB1BF65F7A9'] = {'Orbital Walking Barrage Smoke'},
['23A60681DD4383EC'] = {'Eagle Strafing Run'}, ['2EA01CB1676ACA29'] = {'Eagle Airstrike'},
['1B3BCADABC7EF8D6'] = {'Eagle Smoke Strike'}, ['E44B691DC039A505'] = {'Eagle 500KG Bomb'},
['9D4F7CB4EB34515D'] = {'Eagle Cluster Bomb'}, ['DBB286AD7ED9DF96'] = {'Eagle Gas Strike'},
['0BD0F9D59048E9D1'] = {'Eagle Fast Strike'}, ['DFBB9A0D8FA27D85'] = {'Eagle Air-To-Air Missiles'},
['27BB558C893383CC'] = {'Eagle Napalm Airstrike'}, ['397792815583DA29'] = {'Eagle 110MM Rocket Pods'},
['EC3575E7A93793BB'] = {'Orbital Laser'}, ['AC129AA2DB5EABC9'] = {'Orbital Railcannon'},
}
local PAYLOAD = {[1] = 'double_strafe', [2] = 'strafe', [3] = 'missile', [4] = 'rocket', [5] = 'airstrike', [6] = 'carpet'}
local ZONE = {[0] = 'sphere', [1] = 'box', [2] = 'capsule'}
local function finite(x) return type(x) == 'number' and x == x and x > -1e7 and x < 1e7 end
local function f32(a) local b = a and api.rd(a, 4); return b and api.s_f32(b, 0) or nil end
local function vec3(b, o) return api.s_f32(b, o), api.s_f32(b, o + 4), api.s_f32(b, o + 8) end
local function pos(x, y, z) if finite(x) and finite(y) and finite(z) then return {_p = 1, x = x, y = y, z = z} end end
local function r3(x) return math.floor(x * 1000 + 0.5) / 1000 end
local HUGE = math.huge
local function clone(v, depth)
local t = type(v)
if t == 'number' then if v ~= v or v == HUGE or v == -HUGE then return nil end return v end
if t ~= 'table' then return v end
depth = (depth or 0) + 1
if depth > 12 then return nil end
local o = {}
for k, x in pairs(v) do o[k] = clone(x, depth) end
return o
end
local ORB_READ, REC_READ = 0x3D8, 0x18
local keep = {}
function M.setup(events, profile)
api = events.api()
K = profile.player.strikes
SD = profile.player.stratagems
EVX = profile.events.explosion
if not (K and K.bombardment and K.eagle and K.orbital and SD and EVX) then return false end
for _, k in ipairs({'root', 'stat', 'projectiles', 'explosion', 'patterns', 'descriptor', 'record'}) do
if type(K[k]) ~= 'table' and type(K[k]) ~= 'number' then return false, 'strikes.' .. k .. ' missing' end
end
local hi = 0
for _, v in pairs(K.orbital.row) do hi = math.max(hi, v + 12) end
ORB_READ = math.min(hi, K.orbital.rowStride)
REC_READ = math.max(K.record.hash + 8, K.record.entity + 4, K.record.flags + 1, 0x18)
return true
end
local function hash_mod(lo, hi, n) return ((hi % n) * (4294967296 % n) + lo % n) % n end
local function static_row(w, C, lo, hi)
local root = api.ptr(w.game + K.root)
local blk = root and api.ptr(root + C.slot)
if not blk then return nil end
local n = C.buckets
local i = hash_mod(lo, hi, n)
for _ = 1, n do
local e = api.rd(blk + 16 * i, 12)
if not e then return nil end
local elo, ehi = api.s_u32(e, 0), api.s_u32(e, 4)
if elo == lo and ehi == hi then return blk + C.header + api.s_u32(e, 8) * C.stride end
if elo == 0 and ehi == 0 then return nil end
i = (i + 1) % n
end
end
local function instance_row(w, C, mgr, entity, lo, hi)
local idx = api.map_value(mgr + C.override, entity)
if idx and idx ~= 0xFFFFFFFF then
local copies = api.ptr(mgr + C.copies)
if copies then return copies + idx * C.stride, true end
end
return static_row(w, C, lo, hi), false
end
local function enumerate(w, C)
local root = api.ptr(w.game + K.root)
local blk = root and api.ptr(root + C.slot)
local out = {}
if not blk then return out end
for i = 0, C.buckets - 1 do
local e = api.rd(blk + 16 * i, 12)
if e and (api.s_u32(e, 0) ~= 0 or api.s_u32(e, 4) ~= 0) then
out[#out + 1] = {lo = api.s_u32(e, 0), hi = api.s_u32(e, 4), row = blk + C.header + api.s_u32(e, 8) * C.stride}
end
end
return out
end
local function stat(w, entity, id)
local S = K.stat
local sm = api.ptr(w.game + S.global)
local row = sm and entity and api.map_value(sm + S.table, entity)
if row and row ~= 0xFFFFFFFF then
local rows = api.ptr(sm + S.rows)
local b = rows and api.rd(rows + row * S.rowStride, S.rowStride)
if b then
local n = math.min(api.s_u32(b, 0), S.slots)
for i = 0, n - 1 do
local sid = api.s_u32(b, S.ids + 4 * i)
if sid == 0 then break end
if sid == id then return api.s_f32(b, S.values + 4 * i), true end
end
end
end
return f32(w.game + S.defaults + 4 * id) or 1, false
end
local blast_cache = {}
local function blast(w, ptype)
if type(ptype) ~= 'number' or ptype <= 0 or ptype > 4096 then return nil end
local c = blast_cache[ptype]
if c ~= nil then return c or nil end
local P = K.projectiles
local pr = api.ptr(w.game + P.table + 8 * ptype)
if not pr then return nil end
local xt = api.u32(pr + P.explosion)
local out = {projectile = ptype, speed = f32(pr + P.speed), explosion = xt}
if xt and xt > 0 and xt < EVX.typeBound then
local ex = api.ptr(w.game + EVX.settingsTable + 8 * xt)
if ex then
local X = K.explosion
out.inner, out.outer, out.stagger = f32(ex + X.inner), f32(ex + X.outer), f32(ex + X.stagger)
end
end
if out.speed and not finite(out.speed) then out.speed = nil end
if finite(out.outer) and out.speed then blast_cache[ptype] = out end
return out
end
local function bombardment_settings(w, row)
local F = K.bombardment.f
local b = row and api.rd(row, K.bombardment.stride)
if not b then return nil end
local s = {initial_delay = api.s_f32(b, F.initialDelay), shells_per_salvo = api.s_u32(b, F.numBombs),
salvos = api.s_u32(b, F.numSalvos), shell_interval = api.s_f32(b, F.bombInterval), shell_jitter = api.s_f32(b, F.bombJitter),
salvo_interval = api.s_f32(b, F.salvoInterval), salvo_jitter = api.s_f32(b, F.salvoJitter),
area = api.s_f32(b, F.areaSize), drift_min = api.s_f32(b, F.wanderMin), drift_max = api.s_f32(b, F.wanderMax),
reset_half = api.s_f32(b, F.startHalf), fire_height = api.s_f32(b, F.fireHeight), walk_speed = api.s_f32(b, F.speed),
start_delay = api.s_f32(b, F.startDelay), walk_angle = api.s_f32(b, F.walkAngle), types = {}}
for i = 0, 7 do
local t = api.s_u32(b, F.types + 4 * i)
if t ~= 0 then s.types[#s.types + 1] = t end
end
local bl = blast(w, s.types[1])
s.blast = bl and bl.outer and {inner = bl.inner, outer = bl.outer, stagger = bl.stagger} or nil
s.danger = math.max(8, s.area or 0, bl and bl.outer or 0)
return s
end
local function eagle_settings(w, row)
local F = K.eagle.f
local b = row and api.rd(row, K.eagle.stride)
if not b then return nil end
local s = {payload = PAYLOAD[api.s_u32(b, F.payload)] or api.s_u32(b, F.payload), pattern = api.s_u32(b, F.pattern),
projectile = api.s_u32(b, F.projectile), duration = api.s_f32(b, F.fireDuration), interval = api.s_f32(b, F.bombInterval),
strafe_length = api.s_f32(b, F.strafeLength)}
local bl = blast(w, s.projectile)
s.blast = bl and bl.outer and {inner = bl.inner, outer = bl.outer, stagger = bl.stagger} or nil
s.danger = math.max(8, s.strafe_length or 0, bl and bl.outer or 0)
return s
end
local function orbital_settings(w, row)
local F = K.orbital.f
local b = row and api.rd(row, K.orbital.stride)
if not b then return nil end
local s = {duration = api.s_f32(b, F.duration), speed = api.s_f32(b, F.speed), retarget_radius = api.s_f32(b, F.searchRadius),
zone = ZONE[api.s_u32(b, F.zoneShape)] or api.s_u32(b, F.zoneShape), damage_radius = api.s_f32(b, F.zoneSize),
projectile = api.s_u32(b, F.projectile)}
local bl = blast(w, s.projectile)
s.blast = bl and bl.outer and {inner = bl.inner, outer = bl.outer, stagger = bl.stagger} or nil
s.kind = s.projectile ~= 0 and 'rail' or 'beam'
return s
end
local patterns
local function pattern(w, i)
if not patterns then
local P = K.patterns
local b = api.rd(w.game + P.table, P.count * P.stride)
if not b then return nil end
patterns = {}
for k = 0, P.count - 1 do
local n = math.min(api.s_u32(b, k * P.stride), P.max)
local pts = {}
for j = 0, n - 1 do pts[j + 1] = {api.s_f32(b, k * P.stride + 4 + 8 * j), api.s_f32(b, k * P.stride + 8 + 8 * j)} end
patterns[k] = pts
end
end
return patterns[i]
end
local payload_of, types_of
local links_at = -1e9
local clock = 0
local function payload_links(w, refresh)
if payload_of and not (refresh and clock - links_at >= 2) then return payload_of end
if not payload_of and clock - links_at < 2 then return nil end
links_at = clock
local of, by, any = {}, {}, false
for t = 1, SD.descriptorCount - 1 do
local d = api.ptr(w.game + SD.descriptors + 8 * t)
if d then
any = true
local list, n = api.ptr(d + K.descriptor.payloads), api.u32(d + K.descriptor.payloadCount)
if list and n and n > 0 and n <= 16 then
local b = api.rd(list, 8 * n)
if b then
for i = 0, n - 1 do
local h = api.hex64(api.s_u32(b, 8 * i), api.s_u32(b, 8 * i + 4))
if h ~= '0000000000000000' then
of[h] = of[h] or {}
of[h][#of[h] + 1] = t
by[t] = by[t] or {}
by[t][#by[t] + 1] = h
end
end
end
end
end
end
if not any then return nil end
payload_of, types_of = of, by
return of
end
local MUL = ffi.new('uint64_t', 0x5851F42D) * 4294967296ULL + 0x4C957F2DULL
local INC = ffi.new('uint64_t', 0x14057B7E) * 4294967296ULL + 0xF767814FULL
local INV32, TWO_PI = 2.3283064365386963e-10, 6.2831854820251465
local fbuf = ffi.new('float[2]')
local function step(s) s = s * MUL + INC; return s, tonumber(bit.rshift(s, 32)) * INV32 end
local function frames(T, dt)
if not (finite(T) and finite(dt) and dt > 0) then return nil end
fbuf[0] = T; fbuf[1] = dt
if fbuf[1] <= 0 then return nil end
if fbuf[0] <= 0 then return 1 end
local n = T / dt
if n > 20000 then return math.floor(n) + 1 end
local d, k = fbuf[1], 0
repeat fbuf[0] = fbuf[0] - d; k = k + 1 until fbuf[0] <= 0
return k
end
function M.predict(st, s, A, dt, max_n)
dt, max_n = dt or 1 / 60, max_n or 64
local out, n, frame = {}, 0, 0
local shells, timer, salvos, stimer = st.shells, st.timer, st.salvos, st.salvo_timer
local cx, cy, rng, vx, vy = st.cx, st.cy, st.rng, st.vx or 0, st.vy or 0
local proj, ntypes, per = st.proj or 0, math.max(#s.types, 1), st.per_salvo
local salvo = st.salvo or 0
local guard = 0
if not (per and per > 0 and per <= 4096 and salvos <= 4096 and shells <= 4096 and finite(cx) and finite(cy) and finite(vx) and finite(vy)
and finite(s.shell_interval) and finite(s.shell_jitter) and finite(s.drift_min) and finite(s.drift_max)) then return out, 0, 0 end
while n < max_n and guard < 100000 do
guard = guard + 1
if shells > 0 then
local k = frames(timer, dt)
if not k then break end
frame = frame + k
cx, cy = cx + vx * dt * k, cy + vy * dt * k
local u1, u2, u3, u4, u5
rng, u1 = step(rng); rng, u2 = step(rng)
if shells < per then
local r = (1 - u2) * s.drift_min + u2 * s.drift_max
local th = u1 * TWO_PI
cx, cy = cx + math.cos(th) * r, cy + math.sin(th) * r
end
rng, u3 = step(rng); rng, u4 = step(rng)
n = n + 1
out[n] = {t = r3(frame * dt), x = r3(cx + (u3 + u3 - 1) * A), y = r3(cy + (u4 + u4 - 1) * A), salvo = salvo,
shot = per - shells + 1, projectile = s.types[proj + 1]}
proj = (proj + 1) % ntypes
rng, u5 = step(rng)
timer = s.shell_interval + (u5 + u5 - 1) * s.shell_jitter
shells = shells - 1
elseif salvos > 0 then
local k = frames(stimer, dt)
if not (k and finite(s.salvo_interval) and finite(s.salvo_jitter) and finite(s.reset_half) and finite(st.px) and finite(st.py)) then break end
frame = frame + k
cx, cy = cx + vx * dt * k, cy + vy * dt * k
local u1, u2, u3
rng, u1 = step(rng); rng, u2 = step(rng); rng, u3 = step(rng)
local px, py = st.px + vx * dt * frame, st.py + vy * dt * frame
cx, cy = px + (u1 + u1 - 1) * s.reset_half, py + (u2 + u2 - 1) * s.reset_half
shells, salvos, timer, proj = per, salvos - 1, 0, 0
stimer = s.salvo_interval + (u3 + u3 - 1) * s.salvo_jitter
salvo = salvo + 1
else
break
end
end
return out, shells, salvos
end
local catalog_cache
local calls = {}
local known = {}
function M.note_call(e)
if type(e) ~= 'table' or not e.stratagem then return end
calls[#calls + 1] = {type = e.stratagem, target = e.target, caller = e.caller, source = e.caller_source, t = clock}
while #calls > 32 do table.remove(calls, 1) end
end
local function match_call(w, hex, px, py)
local links = payload_links(w)
local types = links and links[hex]
if not types then return nil end
local best, bd
for i = #calls, 1, -1 do
local c = calls[i]
if clock - c.t <= 30 and c.target then
for _, t in ipairs(types) do
if t == c.type then
local d = math.sqrt((c.target.x - px) ^ 2 + (c.target.y - py) ^ 2)
if d <= 150 and (not bd or d < bd) then best, bd = c, d end
end
end
end
end
return best, types
end
local unlinked = {}
local function classify(w, hex)
local nm = NAMES[hex]
local links = payload_links(w)
if links and not links[hex] and clock - (unlinked[hex] or -1e9) >= 30 then
links = payload_links(w, true)
if links and not links[hex] and links_at == clock then unlinked[hex] = clock end
end
if links and links[hex] then return 'stratagem', nm and nm[1], links[hex] end
return nm and nm[2] or 'unknown', nm and nm[1], nil
end
local ticks = 0
local function entry(entity, hex)
local k = known[entity]
if not k or k.hex ~= hex or (k.tick and k.tick < ticks - 1) then k = {first = clock, fired = {}, hex = hex}; known[entity] = k end
k.seen, k.tick = clock, ticks
return k
end
local function bombardments(w, out, dt)
local C = K.bombardment
local mgr = api.ptr(w.game + C.global)
if not mgr then return true end
local active = api.u32(mgr + C.active)
if active == 0 then return true end
if not active or active > 512 then return false end
local recs, rows, params = api.ptr(mgr + C.records), api.ptr(mgr + C.rows), api.ptr(mgr + C.params)
if not (recs and rows and params) then return false end
local clean = true
local R, Pm = C.row, C.param
for i = 0, active - 1 do
local rec = api.ptr(recs + 8 * i)
local rb = rec and api.rd(rec, REC_READ)
local row = api.rd(rows + C.rowStride * i, C.rowStride)
local par = api.rd(params + C.paramStride * i, C.paramStride)
if rb and row and par then
local lo, hi, entity = api.s_u32(rb, K.record.hash), api.s_u32(rb, K.record.hash + 4), api.s_u32(rb, K.record.entity)
local hex = api.hex64(lo, hi)
local srow, upgraded = instance_row(w, C, mgr, entity, lo, hi)
local s = bombardment_settings(w, srow)
if not s then keep[entity] = true end
if s then
local mod = stat(w, entity, K.stat.area)
local A = (s.area or 0) * (mod or 1)
local cx, cy, cz = vec3(row, R.centre)
local vx, vy = api.s_f32(row, R.velocity), api.s_f32(row, R.velocity + 4)
local px, py, pz = vec3(par, Pm.pos)
local st = {shells = api.s_u32(row, R.shells), timer = api.s_f32(row, R.timer), salvos = api.s_u32(row, R.salvos),
salvo_timer = api.s_f32(row, R.salvoTimer), cx = cx, cy = cy, vx = vx, vy = vy, px = px, py = py,
proj = api.s_u32(row, R.projIndex), per_salvo = api.s_u32(par, Pm.perSalvo),
rng = ffi.cast('uint64_t', 0) + api.s_u32(row, R.rng) + api.s_u32(row, R.rng + 4) * 4294967296ULL}
local nsalvos = api.s_u32(par, Pm.salvoCount)
st.salvo = nsalvos - st.salvos - (st.shells > 0 and 1 or 0)
local K_ = entry(entity, hex)
local fired_now = api.s_u32(row, R.fired)
if K_.total_fired and fired_now < K_.total_fired then K_ = {first = clock, fired = {}, hex = hex, seen = clock, tick = ticks}; known[entity] = K_ end
K_.source, K_.name, K_.types = classify(w, hex)
if not K_.call and K_.source == 'stratagem' and clock - K_.first <= 5 then K_.call = match_call(w, hex, px, py) end
local key = tostring(st.rng) .. ':' .. st.shells .. ':' .. st.salvos
if K_.key ~= key then
local prev, fired_n = K_.pred, (K_.total_fired and (fired_now - K_.total_fired) or 0)
if prev and fired_n > 0 then
for j = 1, math.min(fired_n, #prev) do
local p = prev[j]
local bl = blast(w, p.projectile)
local fl = bl and bl.speed and bl.speed > 0 and (s.fire_height or 0) / bl.speed or 0
K_.fired[#K_.fired + 1] = {x = p.x, y = p.y, lands = clock + fl, projectile = p.projectile}
end
end
local pred, sh_left, sv_left = M.predict(st, s, A, dt)
local extra = 0
if (sh_left or 0) + (sv_left or 0) > 0 then
local si, vi = finite(s.shell_interval) and s.shell_interval or 0, finite(s.salvo_interval) and s.salvo_interval or 0
extra = sh_left * si + sv_left * (vi + math.max(st.per_salvo - 1, 0) * si)
end
K_.pred, K_.extra, K_.pred_at = pred, extra, clock
K_.key = key
K_.total_fired = fired_now
end
local age = clock - K_.pred_at
local nxt = {}
for _, p in ipairs(K_.pred) do
nxt[#nxt + 1] = {t = r3(math.max(p.t - age, 0)), x = p.x, y = p.y, salvo = p.salvo, shot = p.shot, projectile = p.projectile}
end
local live = {}
for _, f in ipairs(K_.fired) do if f.lands >= clock then live[#live + 1] = f end end
K_.fired = live
local in_flight = {}
for j, f in ipairs(live) do in_flight[j] = {x = f.x, y = f.y, lands_in = r3(f.lands - clock), projectile = f.projectile} end
local walking = (vx * vx + vy * vy) > 1e-6
local total = st.per_salvo * nsalvos
local remaining = st.shells + st.salvos * st.per_salvo
local last = K_.pred[#K_.pred]
local span = math.max((last and last.t or 0) + K_.extra - age, 0)
local drift = math.max(st.per_salvo - 1, 0) * (s.drift_max or 0)
local outer = s.blast and s.blast.outer or 0
local env_r = A * math.sqrt(2) + outer + drift + (s.reset_half or 0) * math.sqrt(2)
local strike = {kind = 'barrage', id = entity, settings = hex, name = K_.name, source = K_.source,
stratagem = K_.call and K_.call.type or (K_.types and #K_.types == 1 and K_.types[1]) or nil,
caller = K_.call and K_.call.caller or nil, caller_source = K_.call and K_.call.source or nil,
owned = rb:byte(K.record.flags + 1) % 2 == 1, upgraded = upgraded, started = K_.first,
shape = walking and 'walking' or 'square', center = pos(cx, cy, cz), origin = pos(px, py, pz),
half = r3(A), area_modifier = mod, drift = {min = s.drift_min, max = s.drift_max}, reset_half = s.reset_half,
blast = s.blast, danger = s.danger,
shells = {per_salvo = st.per_salvo, salvos = nsalvos, salvo = st.salvo, salvos_left = st.salvos,
left_in_salvo = st.shells, fired = fired_now, total = total, remaining = remaining,
next_in = st.shells > 0 and st.timer or st.salvo_timer, interval = s.shell_interval,
salvo_interval = s.salvo_interval},
next = nxt, in_flight = in_flight, time_left = r3(span),
confidence = {shape = 'code', center = 'data', next = 'replica', in_flight = 'estimate', envelope = 'derived',
time_left = K_.extra > 0 and 'estimate' or 'replica'}}
if walking then
strike.velocity = {x = vx, y = vy}
strike.heading = math.atan2(vy, vx)
strike['end'] = pos(cx + vx * span, cy + vy * span, cz)
strike.envelope = {shape = 'capsule', a = pos(cx, cy, cz), b = strike['end'], radius = r3(env_r)}
else
strike.envelope = {shape = 'circle', center = pos(cx, cy, cz), radius = r3(env_r)}
end
out[#out + 1] = strike
end
else
local ent = rb and api.s_u32(rb, K.record.entity)
if ent then keep[ent] = true else clean = false end
end
end
return clean
end
local function player_of(avatar)
if not avatar or avatar == 0 then return nil end
local ok, list = pcall(api.players, true)
if not ok or type(list) ~= 'table' then return nil end
for _, p in ipairs(list) do
if p.avatar == avatar then return {_pl = 1, peer = p.peer, slot = p.slot, is_local = p.is_local} end
end
end
local function eagles(w, out)
local C = K.eagle
local mgr = api.ptr(w.game + C.global)
if not mgr then return true end
local active = api.u32(mgr + C.active)
if active == 0 then return true end
if not active or active > 64 then return false end
local recs, rows, params = api.ptr(mgr + C.records), api.ptr(mgr + C.rows), api.ptr(mgr + C.params)
if not (recs and rows and params) then return false end
local clean = true
local R, Pm = C.row, C.param
for i = 0, active - 1 do
local rec = api.ptr(recs + 8 * i)
local rb = rec and api.rd(rec, REC_READ)
local row = api.rd(rows + C.rowStride * i, C.rowStride)
local par = api.rd(params + C.paramStride * i, C.paramStride)
if rb and row and par then
local lo, hi, entity = api.s_u32(rb, K.record.hash), api.s_u32(rb, K.record.hash + 4), api.s_u32(rb, K.record.entity)
local hex = api.hex64(lo, hi)
local srow, upgraded = instance_row(w, C, mgr, entity, lo, hi)
local s = eagle_settings(w, srow)
if not s then keep[entity] = true end
if s then
local sx, sy, sz = vec3(par, Pm.start)
local ax, ay, az = vec3(par, Pm.attack)
local h = math.atan2(ay - sy, ax - sx)
local c, sn = math.cos(h), math.sin(h)
local K_ = entry(entity, hex)
local stg = R.stratagem and api.s_u32(row, R.stratagem) or 0
if stg == 0 then stg = api.s_u32(par, Pm.stratagem) end
local nm = NAMES[hex]
local strike = {kind = 'eagle', id = entity, settings = hex, name = nm and nm[1], source = 'stratagem',
stratagem = stg, thrower = api.s_u32(row, R.thrower), owned = rb:byte(K.record.flags + 1) % 2 == 1,
caller = player_of(api.s_u32(row, R.thrower)), caller_source = 'thrower',
upgraded = upgraded, started = K_.first, state = api.s_u32(row, R.state), progress = api.s_f32(row, R.progress),
position = pos(vec3(row, R.position)), aim = pos(vec3(row, R.aim)), target = pos(ax, ay, az),
approach = pos(sx, sy, sz), heading = h, payload = s.payload, blast = s.blast, danger = s.danger,
interval = s.interval, duration = s.duration,
confidence = {target = 'data', heading = 'data', points = 'code', strafe = 'code', envelope = 'derived'}}
local outer = s.blast and s.blast.outer or 0
if s.payload == 'strafe' or s.payload == 'double_strafe' then
local L = s.strafe_length or 0
strike.shape = 'strafe'
strike.from, strike.to = pos(ax, ay, az), pos(ax + c * L, ay + sn * L, az)
strike.width = math.max(outer, 1)
strike.envelope = {shape = 'capsule', a = strike.from, b = strike.to, radius = r3(math.max(outer, 4))}
elseif s.payload == 'airstrike' or s.payload == 'carpet' then
local pts = pattern(w, s.pattern) or {{0, 0}}
local list, r = {}, 0
for j, p in ipairs(pts) do
local px_, py_ = ax + p[1] * c - p[2] * sn, ay + p[1] * sn + p[2] * c
list[j] = pos(px_, py_, az)
r = math.max(r, math.sqrt(p[1] * p[1] + p[2] * p[2]))
end
strike.shape, strike.points, strike.pattern = 'pattern', list, s.pattern
strike.envelope = {shape = 'circle', center = pos(ax, ay, az), radius = r3(r + outer)}
else
strike.shape = 'point'
strike.envelope = {shape = 'circle', center = pos(ax, ay, az), radius = r3(math.max(outer, s.danger or 8))}
strike.confidence.envelope = 'estimate'
end
out[#out + 1] = strike
end
else
local ent = rb and api.s_u32(rb, K.record.entity)
if ent then keep[ent] = true else clean = false end
end
end
return clean
end
local function orbitals(w, out)
local C = K.orbital
local mgr = api.ptr(w.game + C.global)
if not mgr then return true end
local active = api.u32(mgr + C.active)
if active == 0 then return true end
if not active or active > 64 then return false end
local recs, rows = api.ptr(mgr + C.records), api.ptr(mgr + C.rows)
if not (recs and rows) then return false end
local clean = true
local R = C.row
for i = 0, active - 1 do
local rec = api.ptr(recs + 8 * i)
local rb = rec and api.rd(rec, REC_READ)
local row = api.rd(rows + C.rowStride * i, ORB_READ)
if rb and row then
local lo, hi, entity = api.s_u32(rb, K.record.hash), api.s_u32(rb, K.record.hash + 4), api.s_u32(rb, K.record.entity)
local hex = api.hex64(lo, hi)
local srow, upgraded = instance_row(w, C, mgr, entity, lo, hi)
local s = orbital_settings(w, srow)
if not s then keep[entity] = true end
if s then
local K_ = entry(entity, hex)
local nm = NAMES[hex]
local beam = pos(vec3(row, R.beam))
local strike = {kind = 'orbital', id = entity, settings = hex, name = nm and nm[1], source = 'stratagem',
stratagem = api.s_u32(row, R.stratagem), owned = rb:byte(K.record.flags + 1) % 2 == 1, upgraded = upgraded,
started = K_.first, shape = s.kind, position = beam, origin = pos(vec3(row, R.origin)),
time_left = api.s_f32(row, R.timeLeft), start_in = api.s_f32(row, R.startDelay), speed = s.speed,
retarget_radius = s.retarget_radius, damage_radius = s.damage_radius, zone = s.zone, blast = s.blast,
confidence = {position = 'data', envelope = 'derived'}}
if s.kind == 'rail' then strike.eta = api.s_f32(row, R.railTimer) end
local reach = s.kind == 'beam' and math.max(s.retarget_radius or 0, (s.speed or 0) * math.max(strike.time_left or 0, 0)) or (s.retarget_radius or 0)
strike.envelope = {shape = 'circle', center = beam, radius = r3(reach + math.max(s.damage_radius or 0, s.blast and s.blast.outer or 0))}
out[#out + 1] = strike
end
else
local ent = rb and api.s_u32(rb, K.record.entity)
if ent then keep[ent] = true else clean = false end
end
end
return clean
end
local KIND_OF = {barrage = 'barrage', eagle = 'eagle', orbital = 'orbital'}
function M.list(dt)
local w = api.world(); if not w then return nil end
local out = {}
keep = {}
local clean = {barrage = bombardments(w, out, dt), eagle = eagles(w, out), orbital = orbitals(w, out)}
return out, clean
end
local live_ids, live_first = {}, true
local fdt, fdt_min, fdt_n = 1 / 60, nil, 0
local function frame_dt(dt)
if type(dt) == 'number' and dt > 0 and dt < 0.5 then
fdt_min = math.min(fdt_min or dt, dt); fdt_n = fdt_n + 1
if fdt_n >= 120 then fdt = math.max(1 / 360, math.min(fdt_min, 1 / 15)); fdt_min, fdt_n = nil, 0 end
if fdt_min and fdt_min < fdt then fdt = math.max(1 / 360, fdt_min) end
end
return fdt
end
function M.tick(dt, emit)
clock = clock + (dt or 0)
ticks = ticks + 1
local list, clean = M.list(frame_dt(dt))
if not list then return {} end
local now = {}
for _, s in ipairs(list) do
now[s.id] = s
if not live_ids[s.id] and not live_first then emit('strike_started', clone(s)) end
end
for id, s in pairs(live_ids) do
if not now[id] then
if keep[id] or clean[KIND_OF[s.kind]] == false then
now[id] = s
elseif not live_first then
emit('strike_ended', {id = id, kind = s.kind, name = s.name, settings = s.settings, source = s.source,
stratagem = s.stratagem, duration = r3(clock - (s.started or clock))})
end
end
end
live_ids, live_first = now, false
for id, k in pairs(known) do if clock - (k.seen or 0) > 10 then known[id] = nil end end
return clone(list)
end
function M.advance(dt) clock = clock + (dt or 0) end
function M.reset()
live_ids, live_first, known, calls, payload_of, types_of, catalog_cache = {}, true, {}, {}, nil, nil, nil
blast_cache, unlinked, links_at = {}, {}, -1e9
end
local catalog_links
local function build_catalog()
local w = api.world(); if not w then return nil end
local links = payload_links(w)
if not links then return nil end
if catalog_cache and catalog_links == links then return catalog_cache end
local out, partial = {}, false
for _, kind in ipairs({'bombardment', 'eagle', 'orbital'}) do
local rows = enumerate(w, K[kind])
if #rows == 0 then return nil end
for _, e in ipairs(rows) do
local hex = api.hex64(e.lo, e.hi)
local s = (kind == 'bombardment' and bombardment_settings or kind == 'eagle' and eagle_settings or orbital_settings)(w, e.row)
if not s then partial = true end
if s then
local nm = NAMES[hex]
s.settings, s.component, s.name = hex, kind, nm and nm[1]
s.stratagems = links[hex]
s.source = links[hex] and 'stratagem' or (nm and nm[2]) or 'unknown'
if kind == 'bombardment' then
s.shape = (s.walk_speed or 0) > 0 and 'walking' or 'square'
elseif kind == 'eagle' then
s.shape = (s.payload == 'strafe' or s.payload == 'double_strafe') and 'strafe'
or (s.payload == 'airstrike' or s.payload == 'carpet') and 'pattern' or 'point'
if s.shape == 'pattern' then s.points = pattern(w, s.pattern) end
else
s.shape = s.kind
end
out[hex] = s
end
end
end
if partial or next(links) == nil then return out end
catalog_cache, catalog_links = out, links
return out
end
function M.catalog()
local c = build_catalog()
return c and clone(c)
end
function M.augment(entries)
local cat = build_catalog()
if not cat or type(entries) ~= 'table' then return entries, false end
local w = api.world()
local _ = w and payload_links(w)
for _, d in ipairs(entries) do
local hs = types_of and types_of[d.type]
if hs then
local area = {}
for _, h in ipairs(hs) do if cat[h] then area[#area + 1] = clone(cat[h]) end end
if #area > 0 then d.area = area end
end
end
return entries, true
end
M.frames = frames
return M
]==],
    hdh_pool = [==[
local ffi = ffi
local bit = require('bit')
local M = {}
local api, K, LIM, ST
local TWO32 = 4294967296
local PCG_MUL, PCG_INC = 0x5851F42D4C957F2DULL, 0x14057B7EF767814FULL
local F1 = ffi.new('float[1]')
local function f32(x) F1[0] = x; return F1[0] end
local SCALE = f32(2.3283064e-10)
local SPECIAL_LO, SPECIAL_HI, SPECIAL_TAG = 0x7F827849, 0x857C2CD1, 0x41A4DF74
local REGION_TYPE_STRIDE, REGION_TYPE_FLAG = 0xA8, 9
local TYPE_MODS, DIFF_ROWS, MAX_DIFF_DEFAULT, SET_CAP, ROUNDS = 4, 10, 10, 16, 5
local ITEM_COEF = 8
local RACES = {[2] = 'bugs', [3] = 'bots', [4] = 'illuminate'}
local TMPL_MAX, PICKS_MAX, SETTINGS_CAP_MAX, REGION_KEYS_MAX, REGION_IDS_MAX, ROSTER_MAX, PLANET_MAX =
1024, 256, 65536, 65536, 4096, 256, 1024
local SETTINGS_WHOLE = 65536
local NOTES = {
'biome step (ALGORITHM.md section 2.5) not modelled; terrain = true marks results that depend on it',
'planet and region are taken from each candidate mission (inferred equivalent of the current planet / op row)',
'neutral roster (section 6) and fixed / extra packages (section 7) are not listed',
}
local FAIL = {}
local function fail(why) error(setmetatable({why = why}, FAIL), 0) end
local u32p, f32p = ffi.typeof('const uint32_t *'), ffi.typeof('const float *')
local View = {}
View.__index = View
local function view(addr, len, what)
if len == 0 then return setmetatable({n = 0}, View) end
local s = addr and api.rd(addr, len)
if type(s) ~= 'string' or #s < len then fail(what .. ' unreadable') end
local b = ffi.new('uint8_t[?]', len)
ffi.copy(b, s, len)
return setmetatable({b = b, n = len}, View)
end
local function inside(v, o, w) if o < 0 or o + w > v.n then error('view offset out of range', 0) end end
function View:u8(o) inside(self, o, 1) return self.b[o] end
function View:u16(o) inside(self, o, 2) return self.b[o] + 256 * self.b[o + 1] end
function View:u32(o) inside(self, o, 4) return tonumber(ffi.cast(u32p, self.b + o)[0]) end
function View:f32(o) inside(self, o, 4) return tonumber(ffi.cast(f32p, self.b + o)[0]) end
function View:hex64(o) return api.hex64(self:u32(o), self:u32(o + 4)) end
function View:ptr(o)
local lo, hi = self:u32(o), self:u32(o + 4)
if hi > 0x7FFF then return nil end
local v = lo + hi * TWO32
return v >= 65536 and v or nil
end
local function rd32(addr, what) local v = api.u32(addr); if not v then fail(what .. ' unreadable') end return v end
local function rd8(addr, what) local s = api.rd(addr, 1); if not s then fail(what .. ' unreadable') end return s:byte(1) end
local function u32(x) return x % TWO32 end
local function mul32(a, c) local lo, hi = c % 65536, math.floor(c / 65536); return (a * lo + ((a * hi) % 65536) * 65536) % TWO32 end
local function fold(...)
local m, sh, h = K.hash.mul, K.hash.shift, 0
for i = 1, select('#', ...) do
local d = select(i, ...)
if h == 0 then h = d
else
local k = mul32(m, d)
k = u32(bit.bxor(k, bit.rshift(k, sh)))
h = u32(bit.bxor(mul32(m, k), mul32(m, h)))
end
end
return h
end
local REQUIRED = {
'combo.base', 'combo.slotCount', 'combo.slotN', 'combo.slotStride', 'combo.stride', 'combo.techMax', 'combo.techMin',
'combo.techWeightStride', 'combo.techWeights',
'diff.fallback.bots', 'diff.fallback.default', 'diff.fallback.illuminate', 'diff.fallback.x', 'diff.picks',
'diff.pool.bots', 'diff.pool.default', 'diff.pool.illuminate', 'diff.pool.onlyIfEmpty', 'diff.pool.stride',
'diff.pool.weight', 'diff.stride', 'diff.table', 'diff.tech',
'effdef.category', 'effdef.coef', 'effdef.count', 'effdef.global', 'effdef.key2', 'effdef.stride', 'effdef.subtype',
'effdef.subtypeGroup', 'effdef.type', 'effdef.typeTag', 'effdef.value',
'effq.catCombos', 'effq.catTags', 'effq.max',
'entry.difficulty', 'entry.missionId', 'entry.seed', 'entry.template',
'flags.gateA', 'flags.gateB', 'flags.global',
'glist.count', 'glist.entriesFixed', 'glist.entryStride', 'glist.global', 'glist.itemCount', 'glist.itemStride',
'glist.itemTypeCoef', 'glist.itemTypeTag', 'glist.itemValue', 'glist.maxValues', 'glist.required', 'glist.scope',
'glist.target',
'gmod.idCount', 'gmod.ids', 'gmod.planetCount', 'gmod.planets',
'hash.cullSeed0', 'hash.cullSeed1', 'hash.maxDiffSeed0', 'hash.maxDiffSeed1', 'hash.mul', 'hash.shift',
'map.dst', 'map.prio', 'map.src', 'map.stride', 'map.tag', 'map.techMax', 'map.techMin',
'obj.count', 'obj.entitiesN', 'obj.entitiesOfFirst', 'obj.stride', 'obj.table',
'op.missionCount', 'op.missionIdx', 'op.planet', 'op.region', 'op.type', 'op.typeMax', 'op.valid',
'regionObj.count', 'regionObj.list', 'regionType.table',
'roster.bots', 'roster.bugs', 'roster.illuminate', 'roster.combos0', 'roster.combos0N', 'roster.map',
'roster.mapN', 'roster.rowCount', 'roster.rowStride',
'row.entity', 'row.forced', 'row.tagsAny', 'row.tagsExclRel', 'row.weights',
'session.gate', 'session.global',
'settings.cap', 'settings.empty', 'settings.entryStrideA', 'settings.entryStrideB', 'settings.global',
'settings.mult', 'settings.result', 'settings.retType', 'settings.retValue', 'settings.tableA', 'settings.tableB',
'settings.typeInt',
'tmpl.category', 'tmpl.exclude', 'tmpl.excludeN', 'tmpl.objN', 'tmpl.objStride', 'tmpl.objectives', 'tmpl.race',
'tmpl.specialKey', 'tmpl.stride', 'tmpl.table',
'typeMod.stride', 'typeMod.table', 'vocab.count', 'vocab.table',
'w2.events.count', 'w2.events.idCount', 'w2.events.ids', 'w2.events.planet', 'w2.events.stride',
'w2.gmods.base', 'w2.gmods.count', 'w2.gmods.stride', 'w2.planetFx.count', 'w2.planetFx.ids', 'w2.planetFxStride',
'w2.planetRow.effCount', 'w2.planetRow.effIds', 'w2.planetRowStride', 'w2.region.key', 'w2.regionCount',
'w2.regionStride', 'w2.regions',
'war.curPlanet', 'war.entries', 'war.entryCount', 'war.entryStride', 'war.global', 'war.opMax', 'war.opRows',
'war.opStride', 'war.planetCount', 'war.planetDisabled', 'war.planetOwnerA', 'war.planetOwnerB',
'war.planetStride2', 'war.regionKeyCount', 'war.regionKeys', 'war.regionObjs', 'war.w2',
}
local function key(path)
local v = K
for part in path:gmatch('[^.]+') do if type(v) ~= 'table' then return nil end v = v[part] end
return v
end
function M.setup(events, profile)
api = events.api()
K = type(profile) == 'table' and type(profile.player) == 'table' and profile.player.pool or nil
if type(K) ~= 'table' then return false, 'player.pool missing' end
for _, path in ipairs(REQUIRED) do
if type(key(path)) ~= 'number' then K = nil; return false, 'pool.' .. path .. ' missing' end
end
local W, E = K.w2, K.war
LIM = {
entries = math.floor((E.entryCount - E.entries) / E.entryStride),
missions = K.war.opStride - K.op.missionIdx,
events = math.floor((W.events.count - W.events.planet) / W.events.stride),
eventIds = (W.events.idCount - (W.events.ids - W.events.planet)) / 4,
planetFx = (W.planetFx.count - W.planetFx.ids) / 4,
planetRow = (W.planetRow.effCount - W.planetRow.effIds) / 4,
regions = math.floor((W.regionCount - W.regions) / W.regionStride),
gmods = math.floor((W.gmods.count - W.gmods.base) / W.gmods.stride),
gmodIds = (K.gmod.idCount - K.gmod.ids) / 4,
gmodPlanets = (K.gmod.planetCount - K.gmod.planets) / 4,
effdefs = math.floor((K.effdef.count - (K.effdef.entries or 0)) / K.effdef.stride),
glItems = math.floor(K.glist.itemCount / K.glist.itemStride),
}
ST = nil
return true
end
function M.reset() ST = nil end
local function roster(head)
local R, RW, MP, CB = K.roster, K.row, K.map, K.combo
local h = view(head, R.combos0 + 16 * 8, 'roster head')
local n, mapN = h:u32(R.rowCount), h:u32(R.mapN)
if n > ROSTER_MAX or mapN > ROSTER_MAX then fail('roster count out of range') end
local function array(off, count, stride, what)
if count == 0 then return nil end
local p = h:ptr(off)
if not p then fail(what .. ' pointer null') end
return view(p, count * stride, what)
end
local out = {rows = {}, maps = {}, lists = {}}
local rv = array(0, n, R.rowStride, 'roster rows')
for i = 0, n - 1 do
local o = i * R.rowStride
local w, any, excl = {}, {}, {}
for k = 1, 10 do w[k] = rv:f32(o + RW.weights + 4 * (k - 1)) end
for k = 1, 4 do
any[k] = rv:u32(o + RW.tagsAny + 4 * (k - 1))
excl[k] = rv:u32(o + RW.tagsAny + RW.tagsExclRel + 4 * (k - 1))
end
out.rows[i + 1] = {group = rv:u32(o), ent = rv:hex64(o + RW.entity), w = w, any = any, excl = excl,
forced = rv:u8(o + RW.forced) ~= 0}
end
local mv = array(R.map, mapN, MP.stride, 'roster map')
for i = 0, mapN - 1 do
local o = i * MP.stride
out.maps[i + 1] = {tag = mv:u32(o + MP.tag), src = mv:hex64(o + MP.src), dst = mv:hex64(o + MP.dst),
tmin = mv:u32(o + MP.techMin), tmax = mv:u32(o + MP.techMax), prio = mv:u32(o + MP.prio)}
end
for l = 0, 7 do
local count = h:u32(R.combos0N + 16 * l)
if count > ROSTER_MAX then fail('combination count out of range') end
local cv = array(R.combos0 + 16 * l, count, CB.stride, 'combinations')
local list = {}
for i = 0, count - 1 do
local o = i * CB.stride
local c = {slots = {}, tw = {}, base = cv:f32(o + CB.base), tmin = cv:u32(o + CB.techMin),
tmax = cv:u32(o + CB.techMax)}
for k = 0, CB.slotN - 1 do
c.slots[k + 1] = {group = cv:u32(o + CB.slotStride * k), count = cv:u32(o + CB.slotStride * k + CB.slotCount)}
c.tw[k + 1] = {tech = cv:u32(o + CB.techWeights + CB.techWeightStride * k),
w = cv:f32(o + CB.techWeights + CB.techWeightStride * k + 4)}
end
list[i + 1] = c
end
out.lists[l + 1] = list
end
return out
end
local function statics(game)
if ST and ST.game == game then return ST end
local s = {game = game, vocab = {}, isVocab = {}, rosters = {}}
local vv = view(game + K.vocab.table, 4 * K.vocab.count, 'VOCAB')
for i = 0, K.vocab.count - 1 do
local t = vv:u32(4 * i)
s.vocab[i] = t
s.isVocab[t] = true
end
local tm = view(game + K.typeMod.table, TYPE_MODS * K.typeMod.stride, 'type-modifier table')
for i = 0, TYPE_MODS - 1 do
if tm:u8(i * K.typeMod.stride) == 0 then fail('type-modifier row for type 0 present (not modelled)') end
end
for race, name in pairs(RACES) do s.rosters[race] = roster(game + K.roster[name]) end
ST = s
return s
end
local function vocab_at(C, i)
if i < K.vocab.count then return C.st.vocab[i] end
local v = C.vx[i]
if not v then v = rd32(C.game + K.vocab.table + 4 * i, 'VOCAB[' .. i .. ']'); C.vx[i] = v end
return v
end
local function inSet(S, t) for i = 1, S.n do if S[i] == t then return true end end return false end
local function add(S, t) if S.n < SET_CAP and not inSet(S, t) then S.n = S.n + 1; S[S.n] = t end end
local function addVocab(C, S, t) if C.st.isVocab[t] then add(S, t) end end
local function del(S, t)
for i = 1, S.n do
if S[i] == t then S[i] = S[S.n]; S[S.n] = nil; S.n = S.n - 1; return end
end
end
local function settings_tables(C)
if C.stables then return C.stables end
local T = K.settings
local S = api.ptr(C.game + T.global) or fail('settings pointer null')
local out = {}
for i, off in ipairs({T.tableA, T.tableB}) do
local h = view(S + off, T.mult + 4, 'settings table')
local t = {entries = h:ptr(0), cap = h:u32(T.cap), empty = h:u32(T.empty), mul = h:u32(T.mult)}
if t.cap > SETTINGS_CAP_MAX then fail('settings capacity out of range') end
if t.cap > 0 and not t.entries then fail('settings entries null') end
local size = t.cap * T.entryStrideA * T.entryStrideB
if t.cap > 0 and size <= SETTINGS_WHOLE then t.all = view(t.entries, size, 'settings entries') end
out[i] = t
end
C.stables = out
return out
end
local function settings_find(C, k)
local hit = C.settings[k]
if hit ~= nil then return hit end
local T = K.settings
hit = false
for _, t in ipairs(settings_tables(C)) do
local start, found = mul32(k, t.mul), false
local stride = T.entryStrideA * T.entryStrideB
for i = 0, t.cap - 1 do
local slot = bit.band(t.cap - 1, u32(i + start))
local e, o = t.all, stride * slot
if not e then e, o = view(t.entries + o, T.result + T.retValue + 4, 'settings entry'), 0 end
local ek = e:u32(o)
if ek == t.empty then
if k == t.empty then found = true end
elseif ek == k then found = true end
if found or ek == t.empty then
if found then hit = {type = e:u32(o + T.result + T.retType), value = e:u32(o + T.result + T.retValue)} end
break
end
end
if found then break end
end
C.settings[k] = hit
return hit
end
local function max_diff(C)
if C.maxDiff then return C.maxDiff end
local p = settings_find(C, fold(K.hash.maxDiffSeed0, K.hash.maxDiffSeed1))
local v = (p and p.type == K.settings.typeInt) and p.value or MAX_DIFF_DEFAULT
v = math.min(v, MAX_DIFF_DEFAULT)
if v == 0 then fail('max difficulty setting is 0') end
C.maxDiff = v
return v
end
local function diff_row(C, difficulty)
local d = difficulty
if d == 0 then d = 1 elseif d > max_diff(C) then d = max_diff(C) end
if not C.diff then C.diff = view(C.game + K.diff.table, DIFF_ROWS * K.diff.stride, 'difficulty table') end
return (d - 1) * K.diff.stride
end
local function war_tables(C)
local W, E = K.w2, K.war
local w2 = C.w2
local P = C.P
C.pl = {disabled = rd8(C.war + E.planetDisabled + K.w2.planetRowStride * P, 'planet flag'),
ownerA = rd32(C.war + E.planetOwnerA + E.planetStride2 * P, 'planet owner'),
ownerB = rd32(C.war + E.planetOwnerB + E.planetStride2 * P, 'planet owner')}
local nr = rd32(w2 + W.regionCount, 'region count')
if nr > LIM.regions then fail('region count out of range') end
local rv = view(w2 + W.regions, nr * W.regionStride, 'regions')
C.regions = {}
for i = 0, nr - 1 do
local o = i * W.regionStride
C.regions[i + 1] = {planet = rv:u32(o), region = rv:u32(o + 4), key = rv:u32(o + W.region.key)}
end
C.regionTypes = view(C.game + K.regionType.table, K.op.typeMax * REGION_TYPE_STRIDE, 'op type table')
end
local function op_region(C, ops, o)
local ty = ops:u32(o + K.op.type)
if ty >= K.op.typeMax or C.regionTypes:u8(REGION_TYPE_STRIDE * ty + REGION_TYPE_FLAG) == 0 then return -1 end
local planet, region = ops:u16(o + K.op.planet), ops:u8(o + K.op.region)
for _, r in ipairs(C.regions) do
if r.planet == planet and r.region == region then return region end
end
return -1
end
local function effdefs(C)
if C.defs then return C.defs end
local D, F = api.ptr(C.game + K.effdef.global) or fail('effect definitions pointer null'), K.effdef
local n = rd32(D + F.count, 'effect definition count')
if n > LIM.effdefs then fail('effect definition count out of range') end
local v = view(D + (F.entries or 0), n * F.stride, 'effect definitions')
local defs = {byId = {}, byKey2 = {}}
for k = 0, n - 1 do
local o = k * F.stride
local d = {id = v:u32(o), cat = v:u32(o + F.category), key2 = v:u32(o + F.key2), type = v:u32(o + F.type),
value = v:u32(o + F.value), subtype = v:u32(o + F.subtype), coef = v:f32(o + F.coef)}
defs[k + 1] = d
if not defs.byId[d.id] then defs.byId[d.id] = d end
if not defs.byKey2[d.key2] then defs.byKey2[d.key2] = d end
end
C.defs = defs
return defs
end
local function gated(C)
if C.gated == nil then
local s = api.ptr(C.game + K.session.global) or fail('session pointer null')
local f = api.ptr(C.game + K.flags.global) or fail('flags pointer null')
C.gated = rd8(s + K.session.gate, 'session gate') ~= 0 or rd8(f + K.flags.gateA, 'flags gate') ~= 0
or rd8(f + K.flags.gateB, 'flags gate') ~= 0
end
return C.gated
end
local function planet_ids(C, planet)
if C.pids then return C.pids end
local W, G, w2 = K.w2, K.gmod, C.w2
local head, tail = {}, {}
local function ids(out, v, off, n) for j = 0, n - 1 do out[#out + 1] = v:u32(off + 4 * j) end end
local ne = rd32(w2 + W.events.count, 'event count')
if ne > LIM.events then fail('event count out of range') end
local ev = view(w2 + W.events.planet, ne * W.events.stride, 'events')
local idOff, cntOff = W.events.ids - W.events.planet, W.events.idCount - W.events.planet
for i = 0, ne - 1 do
local o = i * W.events.stride
if ev:u32(o) == planet then
local n = ev:u32(o + cntOff)
if n > LIM.eventIds then fail('event effect count out of range') end
ids(head, ev, o + idOff, n)
end
end
local fx = view(w2 + W.planetFx.ids + W.planetFxStride * planet, W.planetFx.count - W.planetFx.ids + 4, 'planet effects')
local nf = fx:u32(W.planetFx.count - W.planetFx.ids)
if nf > LIM.planetFx then fail('planet effect count out of range') end
ids(head, fx, 0, nf)
local pr = view(w2 + W.planetRowStride * planet + W.planetRow.effIds, W.planetRow.effCount - W.planetRow.effIds + 4, 'planet row')
local np = pr:u32(W.planetRow.effCount - W.planetRow.effIds)
if np > LIM.planetRow then fail('planet row effect count out of range') end
ids(head, pr, 0, np)
local ng = rd32(w2 + W.gmods.count, 'global modifier count')
if ng > LIM.gmods then fail('global modifier count out of range') end
local gv = view(w2 + W.gmods.base, ng * W.gmods.stride, 'global modifiers')
for i = 0, ng - 1 do
local o = i * W.gmods.stride
local n = gv:u32(o + G.planetCount)
if n > LIM.gmodPlanets then fail('global modifier planet count out of range') end
local applies = n == 0
for t = 0, n - 1 do if gv:u32(o + G.planets + 4 * t) == planet then applies = true; break end end
if applies then
local ni = gv:u32(o + G.idCount)
if ni > LIM.gmodIds then fail('global modifier effect count out of range') end
ids(tail, gv, o + G.ids, ni)
end
end
C.pids = {head = head, tail = tail}
return C.pids
end
local function region_ids(C, planet, region)
local out = C.rids[region]
if out then return out end
out = {}
if region == -1 then C.rids[region] = out; return out end
local rkey
for _, r in ipairs(C.regions) do if r.planet == planet and r.region == region then rkey = r.key; break end end
local objs = rkey and api.ptr(C.war + K.war.regionObjs)
if not objs then C.rids[region] = out; return out end
local nk = rd32(C.war + K.war.regionKeyCount, 'region key count')
if nk > REGION_KEYS_MAX then fail('region key count out of range') end
local kv = nk > 0 and view(api.ptr(C.war + K.war.regionKeys) or fail('region keys null'), 4 * nk, 'region keys')
local obj
for y = 0, nk - 1 do
if kv:u32(4 * y) == rkey then obj = api.ptr(objs + 8 * y); break end
end
if not obj then C.rids[region] = out; return out end
local nq = rd32(obj + K.regionObj.count, 'region object count')
if nq > REGION_IDS_MAX then fail('region object count out of range') end
if nq == 0 then C.rids[region] = out; return out end
local lv = view(api.ptr(obj + K.regionObj.list) or fail('region object list null'), 4 * nq, 'region object list')
local defs = effdefs(C)
for q = 0, nq - 1 do
local d = defs.byKey2[lv:u32(4 * q)]
if d then out[#out + 1] = d.id end
end
C.rids[region] = out
return out
end
local function Q(C, planet, region, cat)
local mk = region .. ':' .. cat
if C.q[mk] then return C.q[mk] end
local list = {}
if gated(C) then C.q[mk] = list; return list end
local defs, have = effdefs(C), {}
local function addId(id)
if have[id] then return end
local d = defs.byId[id]
if d and (cat == 0 or d.cat == cat) and #list < K.effq.max then list[#list + 1] = d; have[id] = true end
end
local p = planet_ids(C, planet)
for _, part in ipairs({p.head, region_ids(C, planet, region), p.tail}) do
for _, id in ipairs(part) do addId(id) end
end
C.q[mk] = list
return list
end
local function applies(C, v, o)
local G, pl = K.glist, C.pl
if pl.disabled ~= 0 then return false end
local s, target, ok = v:u8(o + G.scope), v:u32(o + G.target), false
if s == 0 then ok = target == C.P
elseif s == 1 then ok = target == pl.ownerB
elseif s == 2 then ok = target == pl.ownerA
elseif s == 3 then ok = true end
local req = v:u32(o + G.required)
return ok and (req == 0 or req == pl.ownerA)
end
local function glist(C)
if C.gl then return C.gl end
local G = K.glist
local L = api.ptr(C.game + G.global) or fail('global list pointer null')
local v = view(L, math.max(G.count + 4, G.entriesFixed * G.entryStride), 'global list')
local gl = {count = v:u32(G.count), ents = {}}
if gl.count > G.entriesFixed then fail('global list count out of range') end
for i = 0, G.entriesFixed - 1 do
local o = i * G.entryStride
local e = {applies = applies(C, v, o), items = {}}
if e.applies then
local n = v:u32(o + G.itemCount)
if n > LIM.glItems then fail('global list item count out of range') end
for k = 0, n - 1 do
local io = o + G.itemStride * k
e.items[k + 1] = {type = v:u8(io), value = v:u32(io + G.itemValue), coef = v:f32(io + ITEM_COEF)}
end
end
gl.ents[i + 1] = e
end
C.gl = gl
return gl
end
local function gcoef(C, m, g)
C.gco = C.gco or {}
local list = C.gco[g]
if not list then
list = {}
local gl = glist(C)
for i = 1, gl.count do
local e = gl.ents[i]
if e.applies then
for _, it in ipairs(e.items) do
if it.type == K.glist.itemTypeCoef and it.value == g then list[#list + 1] = it.coef end
end
end
end
C.gco[g] = list
end
for i = 1, #list do m = f32(m * list[i]) end
if 0 > m then return 0 elseif m > 10000 then return 10000 end
return m
end
local function seeded(C, m, S)
local D, row = K.diff, diff_row(C, m.difficulty)
local dv = C.diff
local picks = dv:u32(row + D.picks)
if picks > PICKS_MAX then fail('seeded pick count out of range') end
local info = {}
if picks > 0 then
local block = row + (m.race == 3 and D.pool.bots or m.race == 4 and D.pool.illuminate or D.pool.default)
local empty, cands, total = S.n == 0, {}, 0
for k = 0, 7 do
local o = block + D.pool.stride * k
local idx, only = dv:u32(o), dv:u8(o + D.pool.onlyIfEmpty)
if idx ~= 0 and only ~= 0 and empty then info.onlyIfEmpty = true end
if idx ~= 0 and (only == 0 or empty) then cands[#cands + 1] = {idx = idx, w = dv:f32(o + D.pool.weight)} end
end
for _, c in ipairs(cands) do total = f32(total + c.w) end
local s = ffi.new('uint64_t', m.seed)
for _ = 1, picks do
if total <= 0 or #cands == 0 then break end
s = s * PCG_MUL + PCG_INC
local r = f32(f32(f32(tonumber(bit.rshift(s, 32))) * SCALE) * total)
local cum = 0
for _, c in ipairs(cands) do
cum = f32(cum + c.w)
if cum >= r then addVocab(C, S, vocab_at(C, c.idx)); break end
end
end
end
local fb = row + (m.race == 3 and D.fallback.bots or m.race == 4 and D.fallback.illuminate or D.fallback.default)
local x = dv:u32(fb + D.fallback.x)
if x == 0 or inSet(S, vocab_at(C, x)) then return info end
local alts = {}
for k = 0, 7 do
local a = dv:u32(fb + 4 * k)
if a == 0 then break end
local t = vocab_at(C, a)
if inSet(S, t) then return info end
alts[#alts + 1] = t
end
addVocab(C, S, vocab_at(C, x))
info.fallbackAlts = alts
return info
end
local function culled(C, t) return settings_find(C, fold(K.hash.cullSeed0, K.hash.cullSeed1, t)) ~= false end
local function tagset(C, m)
local S = {n = 0}
for _, d in ipairs(Q(C, C.P, m.region, K.effq.catTags)) do
if d.type == K.effdef.typeTag then addVocab(C, S, d.value) end
end
local gl, vals = glist(C), {}
for i = 1, K.glist.entriesFixed do
local e = gl.ents[i]
if e.applies then
for _, it in ipairs(e.items) do
if #vals >= K.glist.maxValues then break end
if it.type == K.glist.itemTypeTag and it.value ~= 0 then vals[#vals + 1] = it.value end
end
end
if #vals >= K.glist.maxValues then break end
end
for _, v in ipairs(vals) do addVocab(C, S, vocab_at(C, v)) end
local info = seeded(C, m, S)
local t, T = m.tmpl, K.tmpl
if t:u8(T.category) == 2 and t:u32(T.specialKey) == SPECIAL_LO and t:u32(T.specialKey + 4) == SPECIAL_HI then
addVocab(C, S, SPECIAL_TAG)
end
local excluded = {}
for k = 0, T.excludeN - 1 do
local x = t:u32(T.exclude + 4 * k)
if x == 0 then break end
local tag = vocab_at(C, x)
excluded[tag] = true
del(S, tag)
end
local i = 1
while i <= S.n do
if culled(C, S[i]) then del(S, S[i]) else i = i + 1 end
end
local B = {}
for k = 0, K.vocab.count - 1 do
local v = C.st.vocab[k]
if not inSet(S, v) and not excluded[v] and not culled(C, v) then B[v] = true end
end
local sensitive = info.onlyIfEmpty == true
for _, a in ipairs(info.fallbackAlts or {}) do if B[a] then sensitive = true end end
return S, B, sensitive
end
local function weight(C, c, tech, region)
local mk, memo = tech .. ':' .. region, C.weights[c]
if not memo then memo = {}; C.weights[c] = memo end
local w = memo[mk]
if w then return w end
local base = c.base
for _, p in ipairs(c.tw) do
if p.tech == 0 then break end
if p.tech == tech then base = p.w; break end
end
local m, E, F = 1.0, Q(C, C.P, region, K.effq.catCombos), K.effdef
for _, s in ipairs(c.slots) do
if s.group ~= 0 then
local f = 1.0
for _, d in ipairs(E) do
if d.type == F.typeTag and d.subtype == F.subtypeGroup and d.value == s.group then f = f32(f * d.coef) end
end
m = f32(m * f)
end
end
for _, s in ipairs(c.slots) do m = gcoef(C, m, s.group) end
w = f32(m * base)
memo[mk] = w
return w
end
local function combo_groups(C, R, tech, region)
local groups = {}
for _, list in ipairs(R.lists) do
for _, c in ipairs(list) do
if c.tmin <= tech and tech <= c.tmax then
local w = nil
for _, s in ipairs(c.slots) do
if s.group ~= 0 and s.count > 0 then
w = w or weight(C, c, tech, region)
if not (w <= 0) then groups[s.group] = true end
end
end
end
end
end
return groups
end
local function objective_entities(C, t)
local O, T = K.obj, K.tmpl
if not C.objs then
local v = view(C.game + O.table, O.count * O.stride, 'objective table')
local byId = {}
for q = O.count - 1, 0, -1 do byId[v:u32(q * O.stride)] = q end
C.objs = {v = v, byId = byId}
end
local set, base, eo = {}, T.objectives - T.table, O.entitiesOfFirst - O.table
for j = 0, T.objN - 1 do
local id = t:u32(base + T.objStride * j)
if id ~= 0 then
local o = (C.objs.byId[id] or 0) * O.stride
for k = 0, O.entitiesN - 1 do
local lo, hi = C.objs.v:u32(o + eo + 8 * k), C.objs.v:u32(o + eo + 8 * k + 4)
if lo ~= 0 or hi ~= 0 then set[api.hex64(lo, hi)] = true end
end
end
end
return set
end
local function tag_rule(row, S, B)
local exclB = false
for k = 1, 4 do
local t = row.excl[k]
if t == 0 then break end
if inSet(S, t) then return false, false end
if B[t] then exclB = true end
end
if row.any[1] == 0 then return true, exclB end
local anyB = false
for k = 1, 4 do
local t = row.any[k]
if t ~= 0 and inSet(S, t) then return true, exclB end
if t ~= 0 and B[t] then anyB = true end
end
return false, anyB
end
local function variant(R, ent, tech, S, B)
local prev, terrain = 0, false
for _ = 1, ROUNDS do
local best, sel = -1.0, nil
for _, m in ipairs(R.maps) do
if m.tmin <= tech and tech <= m.tmax and m.src == ent then
if m.tag ~= 0 and B[m.tag] then terrain = true end
if m.tag == 0 or inSet(S, m.tag) then
local p = f32(m.prio)
if p > best then
best = p
if m.prio >= prev then sel = m end
end
end
end
end
if not sel then break end
ent, prev = sel.dst, sel.prio
end
return ent, terrain
end
local function enemies(C, m, R, S, B)
local forcedBy, groups = objective_entities(C, m.tmpl), combo_groups(C, R, m.tech, m.region)
local out, at, sensitive = {}, {}, false
for _, row in ipairs(R.rows) do
local admit, viaObjective, terrain = forcedBy[row.ent] == true, forcedBy[row.ent] == true, false
if not admit and not (row.w[m.tech] <= 0) and (row.forced or groups[row.group]) then
admit, terrain = tag_rule(row, S, B)
sensitive = sensitive or terrain
end
if admit then
local final, vt = variant(R, row.ent, m.tech, S, B)
terrain = terrain or vt
sensitive = sensitive or vt
local e = at[final]
if not e then
e = {entity = final, forced = false, terrain = false, variant_of = final ~= row.ent and row.ent or nil}
local info = api.identity(final)
if type(info) == 'table' then
e.semantic_id = type(info.id) == 'string' and info.id or nil
e.name = type(info.name) == 'string' and info.name or nil
e.display_name = type(info.display) == 'string' and info.display or nil
end
at[final] = e
out[#out + 1] = e
end
e.forced = e.forced or viaObjective
e.terrain = e.terrain or terrain
end
end
return out, sensitive
end
local function mission(C, ops, o, i, ev, ei)
local E = K.entry
local eo = ei * K.war.entryStride
local m = {op = i, entry = ei, mission_id = ev:u32(eo + E.missionId), seed = ev:u32(eo + E.seed),
tpl = ev:u32(eo + E.template), difficulty = ev:u8(eo + E.difficulty), region = op_region(C, ops, o)}
if m.tpl >= TMPL_MAX then fail('template index out of range') end
m.tmpl = C.tmpls[m.tpl] or view(C.game + K.tmpl.table + K.tmpl.stride * m.tpl, K.tmpl.stride, 'template row')
C.tmpls[m.tpl] = m.tmpl
m.race, m.category = m.tmpl:u8(K.tmpl.race), m.tmpl:u8(K.tmpl.category)
local S, B, sensitive = tagset(C, m)
local row = diff_row(C, m.difficulty)
m.tech = math.max(1, math.min(10, C.diff:u8(row + K.diff.tech)))
local R = C.st.rosters[m.race]
local list, rs = {}, false
if R then list, rs = enemies(C, m, R, S, B) end
local tags = {}
for k = 1, S.n do tags[k] = string.format('%08X', S[k]) end
return {op = i, entry = ei, mission_id = m.mission_id, template = m.tpl, seed = m.seed, difficulty = m.difficulty,
tech = m.tech, race = RACES[m.race] or ('race_' .. m.race), category = m.category, region = m.region, tags = tags,
terrain_sensitive = sensitive or rs, enemies = list}
end
local function run(opts)
local w = api.world()
if type(w) ~= 'table' or not w.game then fail('game.dll not open') end
local C = {game = w.game, q = {}, rids = {}, settings = {}, weights = {}, tmpls = {}, vx = {}}
C.st = statics(w.game)
C.war = api.ptr(w.game + K.war.global) or fail('WAR pointer null')
C.w2 = C.war + K.war.w2
local P = opts and opts.planet
if P ~= nil and (type(P) ~= 'number' or P < 0 or P % 1 ~= 0) then fail('opts.planet invalid') end
P = P or rd32(C.war + K.war.curPlanet, 'current planet')
local notes = {}
for k, n in ipairs(NOTES) do notes[k] = n end
if P == 0xFFFFFFFF then return {planet = -1, missions = {}, notes = notes} end
local count = rd32(C.war + K.war.planetCount, 'planet count')
if count > PLANET_MAX or P >= count then fail('planet out of range') end
C.P = P
war_tables(C)
local ops = view(C.war + K.war.opRows, K.war.opMax * K.war.opStride, 'op rows')
local ne = rd32(C.war + K.war.entryCount, 'mission entry count')
if ne > LIM.entries then fail('mission entry count out of range') end
local ev = view(C.war + K.war.entries, ne * K.war.entryStride, 'mission entries')
local missions = {}
for i = 0, K.war.opMax - 1 do
local o = i * K.war.opStride
if ops:u8(o + K.op.valid) ~= 0 and ops:u16(o + K.op.planet) == P then
local n = ops:u8(o + K.op.missionCount)
if n > LIM.missions then fail('op mission count out of range') end
for j = 0, n - 1 do
local ei = ops:u8(o + K.op.missionIdx + j)
if ei < ne then
local ok, r = pcall(mission, C, ops, o, i, ev, ei)
if ok then missions[#missions + 1] = r
else
local why = getmetatable(r) == FAIL and r.why or ('internal error: ' .. tostring(r))
missions[#missions + 1] = {op = i, entry = ei, error = why}
end
end
end
end
end
return {planet = P, missions = missions, notes = notes}
end
function M.current_planet()
local w = api and K and api.world()
local war = w and api.ptr(w.game + K.war.global)
return war and api.u32(war + K.war.curPlanet) or nil
end
function M.compute(opts)
if not (api and K) then return nil, 'not set up' end
local ok, res = pcall(run, opts)
if ok then return res end
if getmetatable(res) == FAIL then return nil, res.why end
return nil, 'internal error: ' .. tostring(res)
end
return M
]==],
    hdh_buffs = [==[
local M={}
local api,B
local BOOSTER_NAMES={[0]='None','Vitality','Stamina','MuscleEnhancement','UAVRecon','IncreasedReinforcementBudget',
'FlexibleReinforcementBudget','HellpodSpaceOptimization','LocalizationConfusion','FastExtraction',
'SlowStunResistance','CombatDrugs','FieryDrop','DoubleSampleChance','DeathMarch','DefensiveAmmoPod',
'BigEnemiesDropSamples','ShockPods','SmokePods','FireExtinguish','FreeEAT'}
local BOOSTER_COUNT=21
local STATUS_LABELS={[2]='bleed',[5]='fire',[13]='fire',[14]='fire',[32]='fire',[33]='fire',[11]='acid',[12]='acid',
[56]='acid',[20]='thornbush',[22]='barbwire',[25]='pure',[34]='radiation',[35]='radiation',[36]='electric',
[43]='toxic_gas',[44]='toxic_gas'}
local HISTORY_MAX=32
local ENTRY_MAX,SLOTS,TYPES=45,8,74
local MAX_INDEX=0x100000
local function num(x)return type(x)=='number'and x==x and x>=0 and x<0x100000000 end
local function finite(x)if type(x)=='number'and x==x and x>-1e9 and x<1e9 then return x end end
local function mv(base,key)
local v=base and key and api.map_value(base,key)
if v and v~=0xFFFFFFFF and v<MAX_INDEX then return v end
end
function M.setup(events,profile)
api=nil;B=nil
local p=type(profile)=='table'and type(profile.player)=='table'and profile.player.buffs
if type(p)~='table'then return false,'profile has no player.buffs section'end
local need={boosters={'table','stride','count','hash','grant','loc'},
history={'global','count','stride','peer','booster','inactive','received'},
team={'global','list','slots'},
status={'global','map','live','refs','timers','timerStride','timerCount','entries','entryStride','entryMax',
'masks','maskStride','slots','stacks','types'}}
for sec,keys in pairs(need)do
if type(p[sec])~='table'then return false,'player.buffs.'..sec..' missing'end
for _,k in ipairs(keys)do if not num(p[sec][k])then return false,'player.buffs.'..sec..'.'..k..' missing'end end
end
local e=p.status.e
if type(e)~='table'then return false,'player.buffs.status.e missing'end
for _,k in ipairs({'type','slot','linger','elapsed','duration','intensity','stacks'})do
if not num(e[k])then return false,'player.buffs.status.e.'..k..' missing'end
end
if p.boosters.count~=BOOSTER_COUNT or p.status.entryMax>ENTRY_MAX or p.status.slots>SLOTS or p.status.types>TYPES
or p.team.slots>8 or p.boosters.stride<p.boosters.loc+4 or p.history.count%p.history.stride~=0
or p.status.stacks+4*p.status.types*p.status.slots>p.status.maskStride or 16*p.status.slots>p.status.stacks
or p.status.entries+p.status.entryMax*p.status.entryStride>p.status.timerStride then
return false,'player.buffs bounds differ from the proven layout'
end
local ok,a=pcall(events.api)
if not ok or type(a)~='table'then return false,'events api unavailable'end
api,B=a,p
return true
end
function M.reset()end
local function booster_ids(w)
local T=B.boosters
local b=api.rd(w.game+T.table,T.count*T.stride)
if not b then return nil end
local byhash={}
for id=0,T.count-1 do
local h=api.s_u32(b,id*T.stride+T.hash)
if byhash[h]==nil then byhash[h]=id end
end
return byhash,b
end
local function booster(id,b)
local T=B.boosters
local o={id=id,name=BOOSTER_NAMES[id]}
if b then
local g=api.s_u32(b,id*T.stride+T.grant)
if g~=0 and g<0x10000 then o.stratagem=g end
end
return o
end
function M.boosters()
local w=api and api.world()
if not w then return nil end
local byhash,tb=booster_ids(w)
if not byhash then return nil end
local H=B.history
local ph=api.ptr(w.game+H.global)
local n=ph and api.u32(ph+H.count)
if not n or n>HISTORY_MAX or n*H.stride>H.count then return nil end
local out={}
for i=0,n-1 do
local r=ph+i*H.stride
local pb=api.rd(r+H.peer,8)
local fb=api.rd(r+H.inactive,1)
local rb=api.rd(r+H.received,1)
local h=api.u32(r+H.booster)
if pb and fb and rb and h then
local lo,hi=api.s_u32(pb,0),api.s_u32(pb,4)
if(lo~=0 or hi~=0)and fb:byte()==0 and rb:byte()~=0 then
local id=byhash[h]
if id then out[api.hex64(lo,hi)]=booster(id,tb)end
end
end
end
return out
end
function M.team()
local w=api and api.world()
if not w then return nil end
local T=B.team
local t=api.ptr(w.game+T.global)
local b=t and api.rd(t+T.list,4*T.slots)
if not b then return nil end
local _,tb=booster_ids(w)
local out={}
for k=0,T.slots-1 do
local id=api.s_u32(b,4*k)
if id>BOOSTER_COUNT then return nil end
if id~=0 and id~=BOOSTER_COUNT then out[#out+1]=booster(id,tb)end
end
return out
end
local function bit_of(mask,t)
local word=api.s_u32(mask,4*math.floor(t/32))
return math.floor(word/2^(t%32))%2==1
end
function M.effects(entity)
local w=api and api.world()
if not w or type(entity)~='number'or entity==0 or entity==0xFFFFFFFF then return nil end
local S=B.status
local R=api.ptr(w.game+S.global)
if not R then return nil end
local idx=mv(R+S.map,entity)
if not idx then return {} end
local live=api.u32(R+S.live)
if not live or live>MAX_INDEX or idx>=live then return nil end
local refs=api.ptr(R+S.refs)
local d=refs and api.ptr(refs+8*idx)
if not d or api.u32(d+8)~=entity then return nil end
local mrows=api.ptr(R+S.masks)
local nslot,ntype=S.slots,S.types
local mb=mrows and api.rd(mrows+idx*S.maskStride,S.stacks+4*ntype*nslot)
if not mb then return nil end
local active={}
for s=0,nslot-1 do
local m=mb:sub(16*s+1,16*s+16)
for t=ntype,127 do if bit_of(m,t)then return nil end end
for t=0,ntype-1 do
if bit_of(m,t)then active[#active+1]={t,s,api.s_u32(mb,S.stacks+4*(t+ntype*s))}end
end
end
local timed={}
local trows=api.ptr(R+S.timers)
local A=trows and trows+idx*S.timerStride
local n=A and api.u32(A+S.timerCount)
if n and n>0 and n<=S.entryMax then
local tb=api.rd(A+S.entries,n*S.entryStride)
if tb then
local e=S.e
for k=0,n-1 do
local o=k*S.entryStride
local t,s=api.s_u32(tb,o+e.type),api.s_u32(tb,o+e.slot)
if t<ntype and s<nslot then
timed[t+ntype*s]={elapsed=finite(api.s_f32(tb,o+e.elapsed)),duration=finite(api.s_f32(tb,o+e.duration)),
intensity=finite(api.s_f32(tb,o+e.intensity)),stacks=api.s_u32(tb,o+e.stacks)}
end
end
end
end
local out={}
for _,a in ipairs(active)do
local t,s,stacks=a[1],a[2],a[3]
local x={type=t,label=STATUS_LABELS[t],slot=s,source='mask'}
local tm=timed[t+ntype*s]
if tm then
x.source='local'
x.elapsed,x.duration,x.intensity=tm.elapsed,tm.duration,tm.intensity
if tm.duration and tm.duration>0 and tm.elapsed then x.time_left=math.max(0,tm.duration-tm.elapsed)end
if stacks==0 and tm.stacks<0x10000 then stacks=tm.stacks end
end
x.stacks=stacks<0x10000 and stacks or nil
out[#out+1]=x
end
return out
end
return M
]==],
    hdh_lobby = [==[
local bit = require('bit')
local api, K, L, S
local M = {}
local TWO32 = 4294967296
local function mul32(a, c) local low, high = c % 65536, math.floor(c / 65536); return (a * low + ((a * high) % 65536) * 65536) % TWO32 end
local function u(x) return x % TWO32 end
local function xor(a, b) return u(bit.bxor(a, b)) end
local function dec64(s)
if type(s) ~= 'string' or #s == 0 or #s > 20 or s:find('[^0-9]') then return nil end
local lo, hi = 0, 0
for i = 1, #s do
local v = lo * 10 + (s:byte(i) - 48)
local carry = math.floor(v / TWO32)
lo = v - carry * TWO32
hi = hi * 10 + carry
if hi >= TWO32 then return nil end
end
return lo, hi
end
local function hex64v(s)
if type(s) ~= 'string' or #s == 0 or #s > 16 or s:find('[^0-9a-fA-F]') then return nil end
local n = #s
local lo = tonumber(s:sub(math.max(1, n - 7)), 16)
local hi = n > 8 and tonumber(s:sub(1, n - 8), 16) or 0
return lo, hi
end
local function int(s)
if type(s) ~= 'string' then return nil end
local d = s:match('^%s*(%-?%d+)%.?0*%s*$')
if not d or #d > 11 then return nil end
return tonumber(d)
end
local handles, next_handle = {}, 0
local function opaque(lo, hi)
if not lo or (lo == 0 and hi == 0) then return nil end
local key = lo .. ':' .. hi
local h = handles[key]
if h then return h end
next_handle = next_handle + 1
h = 'L' .. next_handle
handles[key] = h
return h
end
local PHASE = {[1] = 'ship', [2] = 'mission'}
local PRIVACY = {[0] = 'public', [1] = 'friends', [2] = 'closed', [3] = 'friends_plus'}
local function flag(s) local v = int(s); if v == nil then return nil end return v ~= 0 end
local function named(map) return function(s) local v = int(s); if v == nil then return nil end return map[v] or v end end
local function str(s) if type(s) == 'string' and #s > 0 then return s end end
local function big(s)
local lo, hi = dec64(s)
if not lo then return nil end
if hi < 2097152 then return hi * TWO32 + lo end
return s
end
local PROPS = {
[1] = {'version', str}, [4] = {'players', int}, [5] = {'phase', named(PHASE)}, [6] = {'deployed', flag},
[8] = {'sos', flag}, [9] = {'time_left_pct', int}, [11] = {'war', int}, [12] = {'planet', int},
[14] = {'onboarding', flag}, [15] = {'op_progress_pct', int}, [16] = {'mission_type', int},
[17] = {'difficulty', int}, [18] = {'started', big}, [19] = {'privacy', named(PRIVACY)},
[20] = {'crossplay', int}, [26] = {'nonce', int},
}
local HIDDEN = {[0] = true, [2] = true, [21] = true, [22] = true, [23] = true}
local RAW = {[1] = true, [4] = true, [5] = true, [6] = true, [8] = true, [9] = true, [10] = true, [11] = true,
[12] = true, [14] = true, [15] = true, [16] = true, [17] = true, [18] = true, [19] = true,
[20] = true, [26] = true}
local KEYMAP = {string_key1 = 1, string_key2 = 3, string_key3 = 6, string_key4 = 14, string_key5 = 20, string_key6 = 21,
number_key1 = 5, number_key2 = 7, number_key3 = 11, number_key4 = 12, number_key5 = 17, number_key6 = 19,
number_key7 = 26, number_key8 = 8}
local SEARCH_FIELDS = {version = 1, phase = 5, deployed = 6, onboarding = 14, crossplay = 20, war = 11, planet = 12,
difficulty = 17, privacy = 19, nonce = 26, sos = 8}
local MISSION = {
{'f0', 8}, {'f4', 8}, {'f8', 2}, {'f9', 2}, {'f10', 2}, {'f12', 8}, {'f16', 16}, {'f24', 2},
{'f26', 8},
{'f28', 2},
{'a', 8, 32},
{'b', 2, 8},
{'c', 2, 3},
{'d', 2, 2},
{'f176', 2},
{'e', 8, 4},
{'f197', 2}, {'f198', 2},
{'f', 8, 8},
{'f232', 2},
}
local function mission(s)
if type(s) ~= 'string' or #s < 4 or s:sub(1, 4):lower() ~= 'f3fc' or s:find('[^0-9a-fA-F]') then return nil end
local p, n = 5, #s
local function take(w)
if p + w - 1 > n then return nil end
local t = s:sub(p, p + w - 1); p = p + w
return t
end
local out = {lists = {}}
for _, f in ipairs(MISSION) do
local name, w, max = f[1], f[2], f[3]
if max then
local c = take(2); c = c and tonumber(c, 16)
if not c or c > max then return nil end
local list = {}
for i = 1, c do
local t = take(w); if not t then return nil end
list[i] = tonumber(t, 16)
end
out.lists[name] = list
else
local t = take(w); if not t then return nil end
out[name] = w == 16 and t:lower() or tonumber(t, 16)
end
end
if p ~= n + 1 then return nil end
return out
end
local function need(t, keys, where)
if type(t) ~= 'table' then return where .. ' missing' end
for _, k in ipairs(keys) do if type(t[k]) ~= 'number' then return where .. '.' .. k .. ' missing' end end
end
local LM_READ = 0
function M.setup(events, profile)
api = events and events.api and events.api()
K = profile and profile.player and profile.player.lobby
if not api then return false, 'events api missing' end
if type(K) ~= 'table' then return false, 'player.lobby missing' end
local why = need(K, {'session', 'localPeer', 'hostPeer', 'manager', 'browser'}, 'lobby')
or need(K.mode, {'a', 'aOff', 'b', 'bOff'}, 'lobby.mode')
or need(K.lm, {'handle', 'props', 'propStride', 'propCount', 'members', 'memberMax', 'active', 'state', 'ready', 'count'}, 'lobby.lm')
or need(K.search, {'count', 'cap', 'array', 'refreshing', 'max', 'owner', 'propCount', 'keys', 'keyLen', 'values', 'valueLen', 'propMax', 'size'}, 'lobby.search')
if why then return false, why end
L, S = K.lm, K.search
LM_READ = math.max(L.handle + 8, L.props + L.propStride * L.propCount, L.members + 8 * L.memberMax,
L.active + 1, L.state + 4, L.count + 4)
if S.keys + S.keyLen * S.propMax > S.size or S.values + S.valueLen * S.propMax > S.size then
return false, 'lobby.search layout exceeds result size'
end
return true
end
local function sptr(b, o)
local lo, hi = api.s_u32(b, o), api.s_u32(b, o + 4)
if hi > 0x7FFF then return nil end
local v = lo + hi * TWO32
return v >= 65536 and v or nil
end
local function byte_at(a) local b = a and api.rd(a, 1); return b and b:byte(1) end
local function u64(a) local b = a and api.rd(a, 8); if b then return api.s_u32(b, 0), api.s_u32(b, 4) end end
local function session()
if not api then return nil, 'not set up' end
local w = api.world()
if not w then return nil, 'no world' end
local pa, pb = api.ptr(w.game + K.mode.a), api.ptr(w.game + K.mode.b)
if byte_at(pa and pa + K.mode.aOff) ~= 1 or byte_at(pb and pb + K.mode.bOff) ~= 0 then return nil, 'not playfab' end
local R = api.ptr(w.game + K.session)
if not R then return nil, 'no session' end
return R
end
local function cstr(b, o, max)
local t = b:sub(o + 1, o + max)
local z = t:find('\0', 1, true)
return z and t:sub(1, z - 1) or t, z ~= nil
end
function M.lobby()
local R, why = session()
if not R then return nil, why end
local b = api.rd(R + K.manager, LM_READ)
if not b then return nil, 'lobby unreadable' end
if api.s_u32(b, L.handle) == 0 and api.s_u32(b, L.handle + 4) == 0 then return nil, 'no lobby' end
if b:byte(L.active + 1) == 0 then return nil, 'lobby inactive' end
if api.s_u32(b, L.state) ~= L.ready then return nil, 'lobby not ready' end
local llo, lhi = u64(R + K.localPeer)
local hlo, hhi = u64(R + K.hostPeer)
if not llo or not hlo then return nil, 'session unreadable' end
local host_is_local = (hlo == 0 and hhi == 0) or (hlo == llo and hhi == lhi)
if host_is_local then hlo, hhi = llo, lhi end
local out = {host_is_local = host_is_local, members = {}, props = {}, raw = {}}
local count = math.min(api.s_u32(b, L.count), L.memberMax, 4)
for i = 0, count - 1 do
local lo, hi = api.s_u32(b, L.members + 8 * i), api.s_u32(b, L.members + 8 * i + 4)
if lo ~= 0 or hi ~= 0 then
out.members[#out.members + 1] = {id = opaque(lo, hi), is_local = lo == llo and hi == lhi,
is_host = lo == hlo and hi == hhi}
end
end
for i = 0, L.propCount - 1 do
if not HIDDEN[i] then
local text, terminated = cstr(b, L.props + L.propStride * i, L.propStride)
if terminated and #text > 0 then
local d = PROPS[i]
if d then out.props[d[1]] = d[2](text) end
if RAW[i] then out.raw['p' .. i] = text end
if i == 3 then out.props.host = opaque(dec64(text)) end
if i == 10 then out.mission = mission(text) end
end
end
end
return out
end
local function marker(v, lo, hi)
if type(v) ~= 'string' or v:sub(1, 4) ~= 'hm1|' then return nil, false end
local loader, version, owner = v:match('^hm1|([^|]*)|([^|]*)|([^|]*)$')
local olo, ohi = hex64v(owner)
if not olo or olo ~= lo or ohi ~= hi then return nil, true end
if #loader == 0 or #loader > 32 or #version > 32 or (loader .. version):find('[^%w%._%-+]') then return nil, true end
return {loader = loader, version = version}, true
end
local function result(b)
local lo, hi = api.s_u32(b, S.owner), api.s_u32(b, S.owner + 4)
if lo == 0 and hi == 0 then return nil end
local n = math.min(api.s_u32(b, S.propCount), S.propMax, 30)
local kv = {}
for k = 0, n - 1 do
local key = cstr(b, S.keys + S.keyLen * k, S.keyLen)
local val = cstr(b, S.values + S.valueLen * k, S.valueLen)
if #key > 0 and not key:find('[^%w_]') and kv[key] == nil then kv[key] = val end
end
local r = {owner = opaque(lo, hi), props = {}}
local hl, hh = dec64(kv.string_key2)
r.host_matches_owner = hl ~= nil and hl == lo and hh == hi
for name, prop in pairs(SEARCH_FIELDS) do
for key, p in pairs(KEYMAP) do
if p == prop and kv[key] then r[name] = PROPS[prop][2](kv[key]) end
end
end
for key, val in pairs(kv) do
local p = KEYMAP[key]
if key == 'string_key30' and val:sub(1, 4) == 'hm1|' then
r.marker = marker(val, lo, hi)
elseif p then
if not HIDDEN[p] and p ~= 3 then r.props[key] = val end
end
end
return r
end
function M.search()
local R, why = session()
if not R then return nil, why end
local h = api.ptr(R + K.browser)
if not h then return nil, 'no browser' end
local lo = math.min(S.count, S.cap, S.array, S.refreshing)
local hb = api.rd(h + lo, math.max(S.count + 4, S.cap + 4, S.array + 8, S.refreshing + 1) - lo)
if not hb then return nil, 'browser unreadable' end
if hb:byte(S.refreshing - lo + 1) ~= 0 then return {refreshing = true, results = {}} end
local out = {refreshing = false, results = {}}
local n = math.min(api.s_u32(hb, S.count - lo), api.s_u32(hb, S.cap - lo), S.max, 50)
local arr = sptr(hb, S.array - lo)
if n <= 0 or not arr then return out end
local pb = api.rd(arr, 8 * n)
if not pb then return nil, 'results unreadable' end
for i = 0, n - 1 do
local rp = sptr(pb, 8 * i)
local b = rp and api.rd(rp, S.size)
local r = b and result(b)
if r then out.results[#out.results + 1] = r end
end
return out
end
function M.reset() handles, next_handle = {}, 0 end
return M
]==],
    hdh_backpack = [==[
local M={}
local api,B,EN,INV,WS,player
local U32=4294967296
local NONE_NET=0x7FFF
local HEAT_CAP=100.0
local LOW_FILL=0.31
local DRONE_ACTIONS={[2654]='launch',[2655]='dock',[2658]='reload',[2659]='rearm',[2660]='rearm'}
local MAX_INDEX=0x1000000
local function num(x)return type(x)=='number'and x==x and x>=0 and x<U32 end
local function finite(x)if type(x)=='number'and x==x and x>-1e9 and x<1e9 then return x end end
local function mv(base,key)
local v=base and key and api.map_value(base,key)
if v and v~=0xFFFFFFFF and v<MAX_INDEX then return v end
end
local function f32(a)local b=a and api.rd(a,4);return b and finite(api.s_f32(b,0))or nil end
local function u8(a)local b=a and api.rd(a,1);return b and b:byte()or nil end
local function clamp01(x)if x then return math.max(0,math.min(1,x))end end
local function hash_mod(lo,hi,n)return((hi%n)*(U32%n)+lo%n)%n end
local function span(t,w)local m=0;for _,v in pairs(t)do if v+w>m then m=v+w end end return m end
local function need(t,keys,where)
if type(t)~='table'then return where..' missing'end
for _,k in ipairs(keys)do if not num(t[k])then return where..'.'..k..' missing'end end
end
local CFG={'map','rows','stride','registry','buckets','base'}
function M.setup(events,profile,player_module)
api=nil;B=nil
local p=type(profile)=='table'and type(profile.player)=='table'and profile.player.backpacks
if type(p)~='table'then return false,'profile has no player.backpacks section'end
local ev=type(profile.events)=='table'and profile.events.entities
local why=need(ev,{'global','map','descriptors','descriptorStride','descriptorEntity'},'events.entities')
or need(profile.player.inventory,{'global','table','rows','rowStride'},'player.inventory')
or need(profile.player.weaponState,{'backpackSlot','noEntity'},'player.weaponState')
or need(profile.player.weaponState and profile.player.weaponState.deposit,{'global','map','rows','stride'},'weaponState.deposit')
or need(profile.player.weaponState and profile.player.weaponState.ability,{'global','map','rows','stride'},'weaponState.ability')
or need(p.shield,{'global','map','sync','syncStride','local','localStride'},'backpacks.shield')
or need(p.shield and p.shield.f,{'enabled','up','broken','recharging','value'},'backpacks.shield.f')
or need(p.shield and p.shield.l,{'delay'},'backpacks.shield.l')
or need(p.shield and p.shield.s,{'max','delayHit','delayBreak','rate'},'backpacks.shield.s')
or need(p.shield and p.shield.cfg,CFG,'backpacks.shield.cfg')
or need(p.controller,{'global','map','rows','stride','active','shield'},'backpacks.controller')
or need(p.recharge,{'global','map','value'},'backpacks.recharge')
or need(p.recharge and p.recharge.cfg,CFG,'backpacks.recharge.cfg')
or need(p.recharge and p.recharge.s,{'max'},'backpacks.recharge.s')
or need(p.jumppack,{'global','map','state','stateStride','active','thrust'},'backpacks.jumppack')
or need(p.jumppack and p.jumppack.cfg,CFG,'backpacks.jumppack.cfg')
or need(p.jumppack and p.jumppack.s,{'hover'},'backpacks.jumppack.s')
or need(p.displacement,{'global','map','heat'},'backpacks.displacement')
or need(p.displacement and p.displacement.cfg,CFG,'backpacks.displacement.cfg')
or need(p.displacement and p.displacement.s,{'warn','perWarp','cool'},'backpacks.displacement.s')
or need(p.deposit,{'drone'},'backpacks.deposit')
or need(p.mount,{'global','map','sync','syncStride','count','ids','max'},'backpacks.mount')
or need(p.attach,{'global','map','rows','stride','parent'},'backpacks.attach')
or need(p.explosive,{'global','map','sync','syncStride','local','localStride'},'backpacks.explosive')
or need(p.explosive and p.explosive.f,{'detonated','armed','fuse','started'},'backpacks.explosive.f')
or need(p.explosive and p.explosive.l,{'remaining','running'},'backpacks.explosive.l')
if why then return false,why end
local function span_(t,w)local m=0;for _,v in pairs(t)do if v+w>m then m=v+w end end return m end
if p.shield.syncStride<span_(p.shield.f,4) or p.explosive.syncStride<span_(p.explosive.f,4) or p.shield.localStride<p.shield.l.delay+4 or p.controller.stride<p.controller.shield+4
or p.jumppack.stateStride<=p.jumppack.thrust or p.mount.max>8 or p.mount.syncStride<p.mount.ids+4*p.mount.max
or p.explosive.syncStride<p.explosive.f.started+1 or p.explosive.localStride<p.explosive.l.remaining+4
or p.attach.stride<p.attach.parent+4 then
return false,'player.backpacks bounds differ from the proven layout'
end
local ok,a=pcall(events.api)
if not ok or type(a)~='table'then return false,'events api unavailable'end
if type(player_module)~='table'or type(player_module.ammo)~='function'or type(player_module.health)~='function'then
return false,'player module unavailable'
end
api,B,EN,INV,WS,player=a,p,ev,profile.player.inventory,profile.player.weaponState,player_module
return true
end
function M.reset()end
local function descriptor(w,entity)
local W=api.ptr(w.game+EN.global)
local n=W and mv(W+EN.map,entity)
if not n then return nil end
local d=W+EN.descriptors+EN.descriptorStride*n
if api.u32(d+EN.descriptorEntity)~=entity then return nil end
return d
end
local function settings(w,mgr,cfg,entity,d,registry_only)
local k=not registry_only and mv(mgr+cfg.map,entity)
if k then local rows=api.ptr(mgr+cfg.rows);return rows and rows+k*cfg.stride end
local key=d and api.rd(d,8)
if not key then return nil end
local lo,hi=api.s_u32(key,0),api.s_u32(key,4)
if lo==0 and hi==0 then return nil end
local W=api.ptr(w.game+EN.global)
local T=W and api.ptr(W+cfg.registry)
local n=cfg.buckets
if not T or n<1 or n>4096 then return nil end
local i=hash_mod(lo,hi,n)
for _=1,n do
local e=api.rd(T+16*i,12)
if not e then return nil end
local elo,ehi=api.s_u32(e,0),api.s_u32(e,4)
if elo==lo and ehi==hi then return T+cfg.base+api.s_u32(e,8)*cfg.stride end
if elo==0 and ehi==0 then return nil end
i=(i+1)%n
end
end
local function manager(w,sec)local m=api.ptr(w.game+sec.global);return m end
local function owned(d)local b=d and u8(d+0x14);return b~=nil and b%2==1 end
local function shield_of(w,E,out)
local S=B.shield
local sh=manager(w,S)
local i=sh and mv(sh+S.map,E)
if not i then return nil end
local sy=api.ptr(sh+S.sync)
local sb=sy and api.rd(sy+i*S.syncStride,span(S.f,4))
if not sb then return out end
local f=S.f
out.enabled=sb:byte(f.enabled+1)~=0
out.up=sb:byte(f.up+1)~=0
out.broken=sb:byte(f.broken+1)~=0
out.recharging=sb:byte(f.recharging+1)~=0
out.value=finite(api.s_f32(sb,f.value))
local d=descriptor(w,E)
local st=settings(w,sh,S.cfg,E,d)
local s=st and api.rd(st,math.max(S.s.max,S.s.delayHit,S.s.delayBreak,S.s.rate)+4)
if s then
out.max=finite(api.s_f32(s,S.s.max))
out.recharge_rate=finite(api.s_f32(s,S.s.rate))
out.delay_after_hit=finite(api.s_f32(s,S.s.delayHit))
out.delay_after_break=finite(api.s_f32(s,S.s.delayBreak))
end
if owned(d)then
local lr=api.ptr(sh+S['local'])
local v=lr and f32(lr+i*S.localStride+S.l.delay)
if v then out.delay_left=math.max(0,v)end
end
if out.broken then out.fill=0
elseif out.value and out.max and out.max>0 then out.fill=clamp01(math.max(1,out.value)/out.max)end
return out
end
local function deposit(w,b,out)
local Dp=WS.deposit
local dm=manager(w,Dp)
local j=dm and mv(dm+Dp.map,b)
if not j then return nil end
local rows=api.ptr(dm+Dp.rows)
local rb=rows and api.rd(rows+j*Dp.stride,math.max(8,B.deposit.drone+4))
if not rb then return out end
local count=api.s_u32(rb,0)
local d=descriptor(w,b)
local st=Dp.cfg and settings(w,dm,Dp.cfg,b,d)
local max=st and api.u32(st+(Dp.s and Dp.s.max or 0))
out.count=count<100000 and count or nil
out.max=max and max<100000 and max or nil
local net=api.s_u32(rb,B.deposit.drone)
local drone=net~=0 and net~=NONE_NET and net<0x10000 and api.network_entity(net)or nil
if drone and drone~=0 and drone~=0xFFFFFFFF then return out,drone end
if out.count and out.max then out.fill=out.max>0 and clamp01(out.count/out.max)or 1.0 end
if out.fill then out.low=out.fill<=LOW_FILL end
return out
end
local function drone_of(w,b,drone)
local o={entity=drone}
local Mo=B.mount
local mm=manager(w,Mo)
local r=mm and mv(mm+Mo.map,drone)
local sy=r and api.ptr(mm+Mo.sync)
local rb=sy and api.rd(sy+r*Mo.syncStride,Mo.ids+4*Mo.max)
if rb then
local n=api.s_u32(rb,Mo.count)
if n<=Mo.max then
for k=0,n-1 do
local net=api.s_u32(rb,Mo.ids+4*k)
local e=net~=NONE_NET and net<0x10000 and api.network_entity(net)or nil
local a=e and player.ammo(e)
if a then
o.weapon={entity=e,ammo_type=a.ammo_type,rounds=a.rounds,capacity=a.capacity,mags=a.mags,
mags_max=a.mags_max}
if a.heat then o.weapon.heat={value=a.heat.value,max=a.heat.max,locked=a.heat.locked}end
break
end
end
end
end
local cur,max=player.health(drone)
if cur then o.health,o.health_max=cur,max end
local At=B.attach
local am=manager(w,At)
local ai=am and mv(am+At.map,drone)
local ar=ai and api.ptr(am+At.rows)
local parent=ar and api.u32(ar+ai*At.stride+At.parent)
local d=descriptor(w,b)
local unit=d and api.u32(d+0xC)
if parent and unit then o.docked=parent~=0 and parent==unit end
local A=WS.ability
local abm=manager(w,A)
local xi=abm and mv(abm+A.map,drone)
local xr=xi and api.ptr(abm+A.rows)
local xb=xr and api.rd(xr+xi*A.stride,(A.f and A.f.active or 0x10)+1)
if xb and xb:byte((A.f and A.f.active or 0x10)+1)~=0 then
local id=api.s_u32(xb,A.f and A.f.id or 0)
o.action=DRONE_ACTIONS[id]
if o.action then o.action_elapsed=finite(api.s_f32(xb,A.f and A.f.elapsed or 8))end
end
return o
end
local function recharge(w,b,out)
local Rc=B.recharge
local rm=manager(w,Rc)
local r=rm and mv(rm+Rc.map,b)
if not r then return nil end
local d=descriptor(w,b)
local vr=api.ptr(rm+Rc.value)
local v=vr and f32(vr+4*r)
if not v then return out,owned(d)end
local st=settings(w,rm,Rc.cfg,b,d)
local max=st and f32(st+Rc.s.max)
out.remaining=math.max(0,v)
out.max=max
out.ready=v<=0
if max and max>0 then out.fill=clamp01(1-v/max)end
local J=B.jumppack
local jm=manager(w,J)
local j=jm and mv(jm+J.map,b)
local srows=j and api.ptr(jm+J.state)
local sb=srows and api.rd(srows+j*J.stateStride,J.stateStride)
if sb then
out.in_use=sb:byte(J.active+1)~=0
out.thrust=sb:byte(J.thrust+1)~=0
local js=settings(w,jm,J.cfg,b,d)
local hv=js and u8(js+J.s.hover)
if hv~=nil then out.hover=hv~=0 end
end
out.low=not out.ready and not out.in_use
return out,owned(d)
end
local function displacement(w,b,out)
local Dm=B.displacement
local dm=manager(w,Dm)
local i=dm and mv(dm+Dm.map,b)
if not i then return nil end
local hr=api.ptr(dm+Dm.heat)
local h=hr and f32(hr+4*i)
if not h then return out end
out.heat=math.max(0,math.min(HEAT_CAP,h))
out.heat_max=HEAT_CAP
out.fill=clamp01(1-math.min(1,out.heat/HEAT_CAP))
local d=descriptor(w,b)
local st=settings(w,dm,Dm.cfg,b,d)
local s=st and api.rd(st,math.max(Dm.s.warn,Dm.s.perWarp,Dm.s.cool)+4)
local hs=settings(w,dm,Dm.cfg,b,d,true)
local warn=hs and f32(hs+Dm.s.warn)
if s then
out.warn_at=warn or finite(api.s_f32(s,Dm.s.warn))
out.heat_per_warp=finite(api.s_f32(s,Dm.s.perWarp))
out.cooling=finite(api.s_f32(s,Dm.s.cool))
if out.warn_at then out.low=out.heat>=out.warn_at end
if out.cooling and out.cooling>0 then out.cool_time=out.heat/out.cooling end
end
return out
end
local function explosive(w,b,out)
local X=B.explosive
local xm=manager(w,X)
local e=xm and mv(xm+X.map,b)
if not e then return nil end
local sy=api.ptr(xm+X.sync)
local sb=sy and api.rd(sy+e*X.syncStride,span(X.f,4))
if not sb then return out end
out.armed=sb:byte(X.f.armed+1)~=0
out.started=sb:byte(X.f.started+1)~=0
out.detonated=sb:byte(X.f.detonated+1)~=0
out.fuse=finite(api.s_f32(sb,X.f.fuse))
local lr=owned(descriptor(w,b))and out.armed and api.ptr(xm+X['local'])
local lb=lr and api.rd(lr+e*X.localStride,X.l.remaining+4)
local v=lb and finite(api.s_f32(lb,X.l.remaining))
if v then out.remaining=math.max(0,v)end
return out
end
function M.read(avatar)
local w=api and api.world()
if not w or type(avatar)~='number'or avatar==0 or avatar==0xFFFFFFFF then return nil end
local inv=api.ptr(w.game+INV.global)
local idx=inv and mv(inv+INV.table,avatar)
local rows=idx and api.ptr(inv+INV.rows)
local b=rows and api.u32(rows+idx*INV.rowStride+WS.backpackSlot)
if not b or b==0 or b==0xFFFFFFFF then return nil end
local none=api.u32(w.game+WS.noEntity)
if none and b==none then return nil end
local d=descriptor(w,b)
if not d then return nil end
local out={entity=b,owned=owned(d)}
local o,drone=deposit(w,b,{})
if o then
if drone then
out.type='guard_dog'
out.refills={count=o.count,max=o.max}
out.drone=drone_of(w,b,drone)
local wp=out.drone.weapon
if wp and wp.heat and wp.heat.value and wp.heat.max and wp.heat.max>0 then out.fill=clamp01(1-wp.heat.value/wp.heat.max)
elseif wp and wp.rounds and wp.capacity and wp.capacity>0 then out.fill=clamp01(wp.rounds/wp.capacity)
elseif wp==nil then out.fill=0 end
if out.fill then out.low=out.fill<=LOW_FILL end
else
out.type='deposit';out.count,out.max,out.fill,out.low=o.count,o.max,o.fill,o.low
end
return out
end
o=shield_of(w,b,{})
if o then out.type='shield';o.entity=b;out.shield=o;out.fill=o.fill;return out end
local C=B.controller
local cm=manager(w,C)
local c=cm and mv(cm+C.map,b)
if c then
local cr=api.ptr(cm+C.rows)
local rb=cr and api.rd(cr+c*C.stride,math.max(C.active+1,C.shield+4))
if rb then
out.type='directional_shield'
out.active=rb:byte(C.active+1)~=0
local net=api.s_u32(rb,C.shield)
local E=net~=NONE_NET and net<0x10000 and api.network_entity(net)or nil
out.shield=E and shield_of(w,E,{entity=E})or nil
if out.shield then out.fill=out.shield.fill else out.fill=1.0 end
return out
end
end
local own
o,own=recharge(w,b,{})
if o then
if o.hover==true then
out.type='hover_pack'
if own and o.max and o.remaining then out.fuel,out.fuel_max=math.max(0,o.max-o.remaining),o.max end
out.in_use,out.thrust=o.in_use,o.thrust
if own then out.fill,out.ready,out.low=o.fill,o.ready,o.low end
else
out.type=o.hover==false and'jump_pack'or'recharge'
if out.type=='jump_pack'or own then
out.cooldown_left,out.cooldown,out.ready,out.fill,out.low=o.remaining,o.max,o.ready,o.fill,o.low
end
out.in_use=o.in_use
end
return out
end
local cur,max=player.health(b)
if cur and max then
out.type='health';out.health,out.health_max=cur,max
out.fill=max>0 and clamp01(cur/max)or nil
return out
end
o=displacement(w,b,{})
if o then
out.type='warp_pack'
for k,v in pairs(o)do out[k]=v end
return out
end
o=explosive(w,b,{})
if o then out.type='explosive';out.explosive=o;out.fill=1.0;return out end
out.type='other';out.fill=1.0
return out
end
return M
]==],
    hdh_field = [==[
local ffi=ffi
local L={}
local api,player,EVR,H,Z,ZS,EN,MK,CLK,AT,WP,KINDS,ZNAMES,CATALOG
local MAX_RECORDS,MAX_SLOTS=1048576,1048576
local function hash_mod(lo,hi,n)return((hi%n)*(4294967296%n)+lo%n)%n end
local function i32(v)if v and v>=2147483648 then return v-4294967296 end return v end
local function hexname(h)return string.format('zone_%08x',h)end
function L.setup(events,profile,player_mod,kinds,znames,catalog)
api=events.api();player=player_mod;EVR=profile.events;KINDS=kinds or{};ZNAMES=znames or{};CATALOG=catalog or{}
H=EVR.health;EN=EVR.entities;Z=H and H.zones;ZS=H and H.settings
MK=profile.player and profile.player.marks
local st=profile.player and profile.player.stratagems
CLK=st and st.clock and{global=st.clock,now=st.clockNow}or nil
local bp=profile.player and profile.player.backpacks
AT=bp and bp.attach
WP=profile.player and profile.player.weapons
local on={}
if Z and ZS and type(Z.array)=='number'and type(ZS.registry)=='number'then on[#on+1]='zones'else Z=nil end
if MK and type(MK.global)=='number'then on[#on+1]='marks'else MK=nil end
if H then on[#on+1]='entities'end
return #on>0,table.concat(on,',')
end
function L.has(name)
if name=='zones'then return Z~=nil end
if name=='marks'then return MK~=nil end
return H~=nil
end
local defs,defs_at={},0
local function settings_of(w,mgr,entity,descriptor)
local oi=api.map_value(mgr+ZS.overrideMap,entity)
if oi and oi~=0xFFFFFFFF then
local rows=api.ptr(mgr+ZS.overrideArray)
if rows then return rows+oi*ZS.stride end
end
local d=descriptor and api.rd(descriptor,8)
if not d then return nil end
local lo,hi=api.s_u32(d,0),api.s_u32(d,4)
if lo==0 and hi==0 then return nil end
local W=api.ptr(w.game+EN.global)
local T=W and api.ptr(W+ZS.registry)
if not T then return nil end
local n=ZS.buckets
local b=hash_mod(lo,hi,n)
for _=1,n do
local e=api.rd(T+16*b,12)
if not e then return nil end
local elo,ehi=api.s_u32(e,0),api.s_u32(e,4)
if elo==lo and ehi==hi then return T+ZS.base+api.s_u32(e,8)*ZS.stride end
if elo==0 and ehi==0 then return nil end
b=(b+1)%n
end
end
local function zone_defs(S,now)
if now>defs_at+10 then defs,defs_at={},now end
local c=defs[S]
if c then return c end
local count=Z.count
local list={}
for i=0,count-1 do
local at=S+ZS.zoneStride*i
local b=api.rd(at+ZS.zoneName,4)
local name=b and api.s_u32(b,0)
if name and name~=0 then
local mb=api.rd(at+ZS.zoneMax,4);local cb=api.rd(at+ZS.zoneConstitution,4)
list[#list+1]={index=i,hash=name,name=ZNAMES[name]or hexname(name),
max=mb and i32(api.s_u32(mb,0))or nil,constitution=cb and i32(api.s_u32(cb,0))or 0}
end
end
defs[S]=list
return list
end
L.zone_defs_cache=function()return defs end
local function read_zones(w,mgr,entity,index,record,descriptor,main_max,now)
local S=settings_of(w,mgr,entity,descriptor)
if not S then return nil end
local list=zone_defs(S,now)
if #list==0 then return {} end
local b=api.rd(record+Z.array,4*Z.count)
if not b then return nil end
local out={}
for _,z in ipairs(list)do
local v=i32(api.s_u32(b,4*z.index))
local mx=z.max;if not mx or mx<0 then mx=main_max end
out[#out+1]={index=z.index,hash=z.hash,name=z.name,health=v,max=mx,destroyed=v<=0}
end
return out
end
function L.zones(entity,now)
if not Z then return nil,'zones unavailable for this build'end
local w=api.open();if not w then return nil,'build not matched'end
local mgr=api.ptr(w.game+H.global);if not mgr then return nil end
local index=api.map_value(mgr+H.buckets,entity)
if not index or index==0xFFFFFFFF then return nil,'no health record'end
local live=api.u32(mgr+H.live)
if not live or index>=live or live>MAX_RECORDS then return nil end
local recs=api.ptr(mgr+H.records);local dps=api.ptr(mgr+H.descriptors);local ext=api.ptr(mgr+H.extArray)
if not recs or not dps then return nil end
local d=api.ptr(dps+index*8)
local mb=ext and api.rd(ext+index*H.extStride+H.extFields.maxHealth,4)
return read_zones(w,mgr,entity,index,recs+index*H.stride,d,mb and i32(api.s_u32(mb,0))or nil,now or 0)
end
function L.zone_diff(rec_block,at,prev,entity,index,mgr,descriptor,main_max,now)
if not Z then return nil end
local changed
local base=at+Z.array
for i=0,Z.count-1 do
local v=rec_block:i32(base+4*i)
local p=prev[i]
if p==nil then prev[i]=v
elseif v~=p then
changed=changed or{}
changed[#changed+1]={index=i,before=p,after=v}
prev[i]=v
end
end
if not changed then return nil end
local w=api.world()
local S=w and settings_of(w,mgr,entity,descriptor)
local list=S and zone_defs(S,now or 0)or{}
local by={};for _,z in ipairs(list)do by[z.index]=z end
for _,c in ipairs(changed)do
local z=by[c.index]
c.hash=z and z.hash or nil
c.name=z and z.name or('zone_'..c.index)
local mx=z and z.max;if not mx or mx<0 then mx=main_max end
c.max=mx;c.damage=math.max(c.before,0)-math.max(c.after,0);c.destroyed=c.after<=0 and c.before>0
end
return changed
end
function L.zones_on()return Z~=nil end
local function clock_us(w)
if not CLK then return nil end
local c=api.ptr(w.game+CLK.global)
local b=c and api.rd(c+CLK.now,8)
if not b then return nil end
return api.s_u32(b,0)+api.s_u32(b,4)*4294967296
end
local function health_index(w)
local mgr=api.ptr(w.game+H.global)
return mgr
end
function L.marks(max_age)
if not MK then return nil,'marks unavailable for this build'end
local w=api.open();if not w then return nil,'build not matched'end
local m=api.ptr(w.game+MK.global);if not m then return {}end
local h=api.rd(m+MK.map,20);if not h then return nil end
local slots,cap,empty=api.s_ptr(h,0),api.s_u32(h,8),api.s_u32(h,12)
if not slots or cap==0 or cap>MAX_SLOTS then return {}end
local rows=api.ptr(m+MK.rows);if not rows then return {}end
local sb=api.rd(slots,cap*8);if not sb then return nil end
local now=clock_us(w)
local mgr=health_index(w)
local out={}
for s=0,cap-1 do
local e=api.s_u32(sb,s*8)
if e~=empty then
local idx=api.s_u32(sb,s*8+4)
local r=idx<MAX_SLOTS and api.rd(rows+idx*MK.stride,MK.stride)
if r and r:byte(MK.flag+1)~=0 then
local t=api.s_u32(r,MK.time)+api.s_u32(r,MK.time+4)*4294967296
local age=now and t>0 and(now-t)/1e6 or nil
if not max_age or not age or age<=max_age then
local o={entity=e,marked_at=t/1e6,age=age}
local tp
if mgr then
local hi=api.map_value(mgr+H.buckets,e)
local dps=hi and hi~=0xFFFFFFFF and api.ptr(mgr+H.descriptors)
local d=dps and api.ptr(dps+hi*8)
local db=d and api.rd(d,H.descriptor.size)
if db and api.s_u32(db,H.descriptor.entity)==e then
tp=api.hex64(api.s_u32(db,0),api.s_u32(db,4))
o.position=api.unit_position(api.s_u32(db,H.descriptor.unit))
end
local rp=dps and api.ptr(mgr+H.records)
local rb=rp and api.rd(rp+hi*H.stride,H.stride)
if rb then o.health=i32(api.s_u32(rb,H.record.health));o.life=api.s_u32(rb,H.record.life)end
end
tp=tp or api.entity_type(e)
local info=tp and api.identity(tp)or{}
o.type,o.name,o.display_name,o.faction,o.enemy=tp,info.name,info.display,info.faction,info.kill==true
out[#out+1]=o
end
end
end
end
table.sort(out,function(a,b)return(a.age or 0)<(b.age or 0)end)
return out
end
local LIFE={[0]='alive',[1]='downed'}
local WANT_KINDS={sentry=true,emplacement=true,vehicle=true,drone=true,enemy_turret=true,enemy=true}
local function kind_of(tp)
local k=KINDS[tp]
if k then return k.kind,k end
local info=CATALOG[tp]
if info and info.kill==true and info.kind=='enemy'then return 'enemy',nil end
return nil
end
function L.entities(filter)
if not H then return nil,'entities unavailable'end
local w=api.open();if not w then return nil,'build not matched'end
filter=type(filter)=='table'and filter or{}
local want=filter.kinds
if type(want)=='table'and want[1]~=nil then local set={};for _,k in ipairs(want)do set[k]=true end;want=set end
if type(want)~='table'or next(want)==nil then want={sentry=true,emplacement=true,vehicle=true,drone=true}end
local maxn=math.min(tonumber(filter.max)or 64,256)
local near,r2=filter.near,filter.radius and filter.radius*filter.radius or nil
local mgr=api.ptr(w.game+H.global);if not mgr then return {}end
local hh=api.rd(mgr+H.buckets,20);if not hh then return nil end
local slots,cap,empty=api.s_ptr(hh,0),api.s_u32(hh,8),api.s_u32(hh,12)
local live=api.u32(mgr+H.live)
if not slots or cap==0 or cap>MAX_SLOTS or not live or live>MAX_RECORDS then return {}end
local sb=api.rd(slots,cap*8);if not sb then return nil end
local dps=api.ptr(mgr+H.descriptors);local recs=api.ptr(mgr+H.records);local ext=api.ptr(mgr+H.extArray)
if not dps or not recs then return {}end
local out,vehicles={},{}
for s=0,cap-1 do
local e=api.s_u32(sb,s*8)
if e~=empty then
local idx=api.s_u32(sb,s*8+4)
local d=idx<live and api.ptr(dps+idx*8)
local db=d and api.rd(d,H.descriptor.size)
if db and api.s_u32(db,H.descriptor.entity)==e then
local tp=api.hex64(api.s_u32(db,0),api.s_u32(db,4))
local kind,k=kind_of(tp)
if kind and want[kind]then
local rb=api.rd(recs+idx*H.stride,math.max(H.record.health,H.record.life)+4)
local mb=ext and api.rd(ext+idx*H.extStride+H.extFields.maxHealth,4)
local unit=api.s_u32(db,H.descriptor.unit)
local pos=api.unit_position(unit)
local keep=true
if near and r2 then
if not pos then keep=false else
local dx,dy,dz=pos.x-(near.x or 0),pos.y-(near.y or 0),pos.z-(near.z or 0)
keep=dx*dx+dy*dy+dz*dz<=r2 end
end
if keep and #out<maxn then
local info=api.identity(tp)
local hp=rb and i32(api.s_u32(rb,H.record.health))
local life=rb and api.s_u32(rb,H.record.life)
local o={entity=e,type=tp,kind=kind,name=(k and k.name)or info.display or info.name,faction=info.faction,
health=hp and math.max(hp,0)or nil,health_max=mb and i32(api.s_u32(mb,0))or nil,
life=life and(LIFE[life]or'dead')or nil,position=pos,unit=unit}
if o.health and o.health_max and o.health_max>0 then o.health_frac=o.health/o.health_max end
if kind~='vehicle'and kind~='enemy'and player and player.ammo then
local ok,a=pcall(player.ammo,e)
if ok and a then o.ammo=a end
end
out[#out+1]=o
if kind=='vehicle'then vehicles[unit]=o end
end
end
end
end
end
if next(vehicles)and AT and WP and player and player.ammo then
local wm=api.ptr(w.game+WP.global)
local wh=wm and api.rd(wm+WP.table,20)
local am=api.ptr(w.game+AT.global)
local ar=am and api.ptr(am+AT.rows)
if wh and am and ar then
local ws,wc,we=api.s_ptr(wh,0),api.s_u32(wh,8),api.s_u32(wh,12)
local wb=ws and wc>0 and wc<=MAX_SLOTS and api.rd(ws,wc*8)
if wb then
for s=0,wc-1 do
local wpn=api.s_u32(wb,s*8)
if wpn~=we then
local ai=api.map_value(am+AT.map,wpn)
local parent=ai and ai~=0xFFFFFFFF and api.u32(ar+ai*AT.stride+AT.parent)
local v=parent and vehicles[parent]
if v then
local tp=api.entity_type(wpn)
local ok,a=pcall(player.ammo,wpn)
v.weapons=v.weapons or{}
v.weapons[#v.weapons+1]={entity=wpn,type=tp,name=tp and((KINDS[tp]and KINDS[tp].name)or api.identity(tp).name)or nil,
ammo=ok and a or nil}
end
end
end
end
end
end
return out
end
function L.kind(tp)local k=KINDS[tp];return k and k.kind or nil,k and k.name or nil end
return L
]==],
    hdh_main = [==[
local L={VERSION='0.7.0',DEBUG=false}
local LOG_PATH
pcall(function()
local root=os.getenv('LOCALAPPDATA')
if root and root~=''then LOG_PATH=root..'\\CowboyBingus\\Helldivers2\\Logs\\HD2DataHub.log'end
end)
local log_lines,last_line=0,nil
local function log(text)
if not L.DEBUG then return end
text=tostring(text)
if text==last_line or log_lines>3000 or not LOG_PATH then return end
last_line=text;log_lines=log_lines+1
pcall(function()
local f=io.open(LOG_PATH,'a');if not f then return end
f:write(os.date('%H:%M:%S ')..text..'\n');f:close()
end)
end
local S={phase='new',status_at=0,perf_at=0,perf_mode=nil,profile=nil,want={},opts={},stamps=nil}
local events,player,tactical,strikes,pool,buffs,lobby,backpack,field
local PERF={load={slice_ms=20,instruction_limit=40000000,tick_budget_ms=24},
events={slice_ms=8,instruction_limit=20000000,tick_budget_ms=10}}
local LANES={max_jobs_tick=true,max_requests_tick=true}
local function tune(bridge,now,mode)
if not(bridge.performance and bridge.performance.set)then return false end
if mode==nil then S.perf_mode=nil;return true end
if S.perf_mode==mode and now<S.perf_at then return true end
local want=PERF[mode];local patch={}
local v={}
if bridge.performance.get then
local okg,cur=pcall(bridge.performance.get)
if not(okg and type(cur)=='table'and type(cur.values)=='table')then S.perf_mode,S.perf_at=mode,now+4;return true end
v=cur.values
end
local any=false
for k,x in pairs(want)do local c=tonumber(v[k]);if not c or c<x then patch[k]=x;any=true end end
for k in pairs(LANES)do
if patch[k]~=nil then local c=tonumber(v[k]);if not c or patch[k]<=c then patch[k]=nil end end
end
any=next(patch)~=nil
if not any then S.perf_mode,S.perf_at=mode,now+4;return true end
local ok,why=pcall(bridge.performance.set,patch,{ttl_ms=15000})
if S.perf_mode~=mode then log('host time slice '..mode..': '..(ok and'ok'or('refused: '..tostring(why))))end
S.perf_mode,S.perf_at=mode,now+4
return ok
end
local function identity(bridge)
local ffi=ffi
local function header(name)
local ok,info=pcall(bridge.modules.info,name or'')
local base=ok and type(info)=='table'and tonumber(info.base)
if not base then return nil end
local okr,r=pcall(bridge.memory.region,base)
if not okr or type(r)~='table'or r.state~=0x1000 then return nil end
local p=ffi.cast('const uint8_t *',ffi.cast('uintptr_t',base))
if p[0]~=0x4D or p[1]~=0x5A then return nil end
local u32=ffi.cast('const uint32_t *',p+ffi.cast('const uint32_t *',p+60)[0])
if u32[0]~=0x4550 then return nil end
return tonumber(u32[2]),tonumber(u32[20])
end
local gs,gz=header('game.dll')
local es=header(nil)
if not gs or not es then return nil end
return string.format('%08X:%08X:%08X',gs,gz,es)
end
function L.prepare(bridge)return tune(bridge,bridge.now()/1000,'load')end
function L.init(bridge)
if S.phase=='ready'then return L.describe()end
local profiles=bridge.require('hdh_profile')
local key=identity(bridge)
S.key=key
local profile=key and profiles[key]
if not profile then
S.phase='unsupported'
local known={};for k in pairs(profiles)do known[#known+1]=k end
S.reason='no baked profile for build '..tostring(key)..' (have '..table.concat(known,', ')..')'
log(S.reason)
return L.describe()
end
local catalog=bridge.require('hdh_catalog')
events=bridge.require('hdh_events')
player=bridge.require('hdh_player')
local okt,t=pcall(bridge.require,'hdh_tactical')
tactical=okt and t or nil
local oks,sk=pcall(bridge.require,'hdh_strikes')
strikes=oks and sk or nil
local okp,pm=pcall(bridge.require,'hdh_pool')
pool=okp and pm or nil
local okb,bm=pcall(bridge.require,'hdh_buffs')
buffs=okb and bm or nil
local okl,lm=pcall(bridge.require,'hdh_lobby')
lobby=okl and lm or nil
local okk,km=pcall(bridge.require,'hdh_backpack')
backpack=okk and km or nil
local okf,fm=pcall(bridge.require,'hdh_field')
field=okf and fm or nil
local roots={source={build=profile.build,game=profile.identity.game,exe=profile.identity.exe}}
for k,v in pairs(profile.events)do roots[k]=v end
events.setup(roots,catalog.events,catalog.explosions,log)
events.attach(bridge)
player.setup(events,profile)
if tactical then
local ok,on=pcall(tactical.setup,events,profile,player)
if not ok or not on then log('stratagems/aim off: '..tostring(ok and'profile has no v0.2 sections'or on));tactical=nil end
end
if strikes then
local ok,on=pcall(strikes.setup,events,profile)
if not ok or not on then log('strikes off: '..tostring(ok and'profile has no v0.3 strikes section'or on));strikes=nil end
end
if pool then
local ok,on,why=pcall(pool.setup,events,profile)
if not ok or not on then log('enemy pool off: '..tostring(ok and(why or'profile has no v0.4 pool section')or on));pool=nil end
end
if buffs then
local ok,on,why=pcall(buffs.setup,events,profile)
if not ok or not on then log('buffs off: '..tostring(ok and(why or'no v0.5 buffs section')or on));buffs=nil end
end
if lobby then
local ok,on,why=pcall(lobby.setup,events,profile)
if not ok or not on then log('lobby off: '..tostring(ok and(why or'no v0.5 lobby section')or on));lobby=nil end
end
if backpack then
local ok,on,why=pcall(backpack.setup,events,profile,player)
if not ok or not on then log('backpacks off: '..tostring(ok and(why or'no v0.6 backpacks section')or on));backpack=nil end
end
if field then
local ok,on,which=pcall(field.setup,events,profile,player,catalog.field_kinds,catalog.zone_names,catalog.events and catalog.events.entities)
if not ok or not on then log('field data off: '..tostring(ok and(which or'no v0.7 sections')or on));field=nil
else log('field data: '..tostring(which));if field.zones_on()then events.set_field(field)end end
end
S.profile=profile
S.phase='ready'
log('HD2 Data Hub '..L.VERSION..' ready: build '..profile.build..' ('..key..')')
return L.describe()
end
function L.describe()
local status,why='not_ready',S.reason
if events then status,why=events.build()end
if S.phase=='unsupported'then status='unsupported'end
return {phase=S.phase,build=S.profile and S.profile.build or nil,key=S.key,status=status,reason=why,version=L.VERSION}
end
local EVENT_SET={mission_started=1,mission_ended=1,entity_spawned=1,entity_damaged=1,entity_died=1,entity_killed=1,
player_fired=1,player_hit=1,player_damage_dealt=1,player_kill_credited=1,explosion=1,bughole_destroyed=1,entity_zone_damaged=1}
local KILL_NEEDS={'entity_died','explosion'}
local TACTICAL_EVENTS={stratagem_called=1,stratagem_used=1}
local STRIKE_EVENTS={strike_started=1,strike_ended=1}
local step_body
local RATE={stratagems=10,strikes=10,buffs=4,backpacks=5,lobby=4,marks=10,entities=5}
S.booms={}
function L.attribute(out)
local now=out.now or 0
local keep,deaths={},{}
for _,item in ipairs(out.ev or{})do
local name,e=item[1],item[2]
if name=='explosion'then S.booms[#S.booms+1]={t=now,e=e}
elseif name=='entity_died'then deaths[#deaths+1]=e end
if S.game_ev[name]then keep[#keep+1]=item end
end
local fresh={};for _,b in ipairs(S.booms)do if now-b.t<=0.6 then fresh[#fresh+1]=b end end;S.booms=fresh
local squad
for _,d in ipairs(deaths)do
if d.killer_peer or d.killer_entity then
local means
local pos=d.position
if pos and d.killer_peer then
local best,bd
for _,b in ipairs(S.booms)do
local p=b.e.position
if p and b.e.creditor_peer==d.killer_peer then
local dx,dy,dz=p.x-pos.x,p.y-pos.y,p.z-pos.z;local dd=dx*dx+dy*dy+dz*dz
if dd<=100 and(not bd or dd<bd)then best,bd=b,dd end
end
end
if best then means={kind='explosion',type=best.e.source_type,name=best.e.source_name or best.e.name,
owner_type=best.e.owner_type,owner_name=best.e.owner_name,confidence='explosion'}end
end
local kt=d.killer_type
if not means and kt then
local fk,fname=nil,nil
if field then fk,fname=field.kind(kt)end
local avatar=false
if not fk then
squad=squad or select(2,pcall(function()local _,all=player.read({players=true,players_detail=true});return all end))
for _,p in ipairs(type(squad)=='table'and squad or{})do
if p.entity and p.entity==d.killer_entity then
avatar=true
local wpn=p.weapon and p.weapon.entity
local api=events.api()
local wt=wpn and api.entity_type(wpn)
local info=wt and api.identity(wt)or{}
means={kind='weapon',type=wt,name=info.display or info.name,slot=p.weapon and p.weapon.slot or nil,confidence='held'}
end
end
end
if not means and not avatar then
means={kind=fk or'entity',type=kt,name=fname or d.killer_name,confidence='owner'}
end
end
local k={victim=d.entity,victim_id=d.entity_id,victim_type=d.type,victim_name=d.display_name or d.name,enemy=d.enemy,faction=d.faction,
position=pos,killer=d.killer,killer_peer=d.killer_peer,local_killer=d.local_killer,killer_entity=d.killer_entity,
killer_type=d.killer_type,killer_name=d.killer_name,means=means or{kind='unknown',confidence='none'},
event='kill_attributed',time=d.time,frame=d.frame,mission=d.mission,cause={source='native'}}
keep[#keep+1]={'kill_attributed',k}
end
end
out.ev=keep
end
function L.step(bridge,dt,want,opts)
local t0=bridge.now()
if S.in_step then
S.aborted=(S.aborted or 0)+1;S.boost_until=t0/1000+15
if S.aborted<=5 or S.aborted%100==0 then log('step '..S.aborted..' did not finish (host time slice): load slice for 15 s')end
end
S.in_step=true
local out=step_body(bridge,dt,want,opts,t0)
S.in_step=false
if type(out)=='table'and S.phase=='ready'then
local spent=bridge.now()-t0
out.ms=spent;out.aborted=S.aborted
S.gc_n=(S.gc_n or 0)+1
if spent<2 and S.gc_n%4==0 then pcall(collectgarbage,'step',8)end
end
return out
end
step_body=function(bridge,dt,want,opts,t0)
assert(type(dt)=='number'and dt==dt and dt>=0 and dt<=0.5,'step dt range')
assert(want==nil or(type(want)=='string'and #want<=1024),'step subscriptions bounds')
if opts~=nil then
assert(type(opts)=='table','step options')
for k,v in pairs(opts)do
if k=='rates'then
assert(type(v)=='table','rates table')
for f,hz in pairs(v)do assert(type(f)=='string'and #f<=32 and type(hz)=='number'and hz>=0 and hz<=240,'rate refused')end
elseif k=='zones'then
assert(type(v)=='table'and #v<=16,'zones list');for _,id in ipairs(v)do assert(type(id)=='number'and id>=0 and id<4294967296,'zone entity')end
elseif k=='entities'then
assert(type(v)=='table','entities filter')
for f,x in pairs(v)do assert(f=='kinds'or f=='near'or f=='radius'or f=='max','entities filter key')end
else assert(k=='getters'and type(v)=='boolean','step option refused')end
end
end
if S.phase~='ready'then return {phase=S.phase,reason=S.reason}end
local now=bridge.now()/1000
if want~=nil then
local w,ev={},{}
for name in tostring(want):gmatch('[%w_]+')do w[name]=true;if EVENT_SET[name]then ev[#ev+1]=name end end
S.want=w
S.game_ev={};for _,n in ipairs(ev)do S.game_ev[n]=true end
if w.kill_attributed then for _,n in ipairs(KILL_NEEDS)do if not S.game_ev[n]then ev[#ev+1]=n end end end
events.want(table.concat(ev,','))
S.heavy=w.entity_spawned or w.entity_damaged or w.entity_died or w.entity_killed or w.entity_zone_damaged or w.kill_attributed
end
if opts~=nil then
if opts.rates then S.rates={};for f,hz in pairs(opts.rates)do S.rates[f]=hz end end
if opts.getters~=nil then player.configure({getters=opts.getters})end
if opts.zones then S.zone_ids={};for i,id in ipairs(opts.zones)do S.zone_ids[i]=id end end
if opts.entities then S.entity_filter=opts.entities end
end
tune(bridge,now,((S.want.enemy_pool and pool)or now<(S.boost_until or 0))and'load'or(S.heavy and'events'or nil))
local out={}
dt=tonumber(dt)or 0
if dt>0 and dt<1 then events.tick(dt,bridge.now())end
out.ev,out.gone=events.drain(200)
out.epoch,out.in_mission,out.now=events.state()
if S.want.kill_attributed then
local ok,why=pcall(L.attribute,out)
if not ok and not S.kill_error then S.kill_error=tostring(why);log('kill attribution failed: '..S.kill_error)end
end
local skip={}
local late=bridge.now()-t0>6
local function due(name)
if late then skip[#skip+1]=name;return false end
local hz=(S.rates and S.rates[name])or RATE[name]
if not hz or hz<=0 then return true end
S.due=S.due or{}
if now>=(S.due[name]or 0)then S.due[name]=now+1/hz-0.002;return true end
skip[#skip+1]=name;return false
end
local want_strikes=strikes and(S.want.strikes or S.want.strike_started or S.want.strike_ended)
local function emit(name,e)
e.event,e.time,e.frame,e.mission,e.cause=name,out.now,S.tframe,out.epoch,{source='native'}
out.ev=out.ev or{}
out.ev[#out.ev+1]={name,e}
end
if tactical and(S.want.stratagem_called or S.want.stratagem_used or want_strikes)then
S.tframe=(S.tframe or 0)+1
local tw=S.want
if want_strikes and not S.want.stratagem_called then
tw={};for k,v in pairs(S.want)do tw[k]=v end;tw.stratagem_called=true
end
local ok,why=pcall(tactical.tick,tw,function(name,e)
if name=='stratagem_called'and want_strikes then pcall(strikes.note_call,e)end
if S.want[name]then emit(name,e)end
end)
if not ok and not S.tactical_error then S.tactical_error=tostring(why);log('stratagem events failed: '..S.tactical_error)end
elseif S.tactical_live and tactical then tactical.reset()end
S.tactical_live=S.want.stratagem_called or S.want.stratagem_used or want_strikes
if want_strikes then
local ok,list=pcall(strikes.tick,dt,function(name,e)if S.want[name]then emit(name,e)end end)
if ok then if S.want.strikes and due('strikes')then out.strikes=list end
elseif not S.strikes_error then S.strikes_error=tostring(list);log('strikes read failed: '..S.strikes_error)end
elseif S.strikes_live and strikes then strikes.reset()end
if strikes and not want_strikes and dt>0 and dt<1 then strikes.advance(dt)end
S.strikes_live=want_strikes
local function try(name,fn)
local ok,v=pcall(fn)
if ok then return v end
if not S['err_'..name]then S['err_'..name]=tostring(v);log(name..' read failed: '..tostring(v))end
end
if tactical then
if S.want.stratagems and due('stratagems')then out.stratagems=try('stratagems',tactical.squad)end
if S.want.stratagem_catalog then
out.catalog=try('catalog',tactical.catalog)
if out.catalog and strikes then
local okc,aug,ready=pcall(strikes.augment,out.catalog)
if not okc and not S.err_catalog_area then S.err_catalog_area=tostring(aug);log('catalog_area read failed: '..S.err_catalog_area)end
if okc and not ready and(S.cat_wait or 0)<10 then S.cat_wait=(S.cat_wait or 0)+dt;out.catalog=nil
else S.cat_wait=0;if okc and aug then out.catalog=aug end end
end
end
if S.want.aim then out.aim=try('aim',tactical.aim)end
end
if strikes and S.want.strike_catalog then out.strike_catalog=try('strike_catalog',strikes.catalog)end
if S.want.enemy_pool then
if not pool then out.enemy_pool={error='enemy pool unavailable for this build'}
elseif S.pool_armed then
S.pool_armed=nil
local ok,r,why=pcall(pool.compute)
out.enemy_pool=ok and(r or{error=tostring(why or'no result')})or{error=tostring(r)}
else S.pool_armed=true end
else S.pool_armed=nil end
if S.want.player or S.want.players then
local ok,me,all=pcall(player.read,S.want)
if ok then out.player,out.players=me,all
elseif not S.player_error then S.player_error=tostring(me);log('player read failed: '..S.player_error)end
end
if S.want.buffs and due('buffs')then
if not buffs then out.buffs={error='buffs unavailable for this build'}
else
local ok,r=pcall(function()
local list=out.players
if list==nil then local _;_,list=player.read({players=true})end
local bt=buffs.boosters()or{}
local rows={}
for _,p in ipairs(list or{})do
local b=p.peer and bt[p.peer]
rows[#rows+1]={peer=p.peer,slot=p.slot,is_local=p.is_local,name=p.name,
booster=b and{id=b.id,name=b.name,stratagem=b.stratagem}or nil,
effects=p.entity and buffs.effects(p.entity)or{}}
end
return{team=buffs.team()or{},players=rows}
end)
out.buffs=ok and r or{error=tostring(r)}
end
end
if lobby and out.epoch~=S.lobby_epoch then S.lobby_epoch=out.epoch;pcall(lobby.reset)end
if S.want.backpacks and due('backpacks')then
if not backpack then out.backpacks={error='backpacks unavailable for this build'}
else
local ok,r=pcall(function()
local list=out.players
if list==nil then local _;_,list=player.read({players=true})end
local rows={}
for _,p in ipairs(list or{})do
local okp,bp=true,nil
if p.entity then okp,bp=pcall(backpack.read,p.entity)end
rows[#rows+1]={peer=p.peer,slot=p.slot,is_local=p.is_local,name=p.name,
backpack=okp and bp or nil,error=not okp and tostring(bp)or nil}
end
return rows
end)
out.backpacks=ok and r or{error=tostring(r)}
end
end
if S.want.lobby and due('lobby')then
if not lobby then out.lobby={error='lobby unavailable for this build'}
else local ok,r,why=pcall(lobby.lobby);out.lobby=ok and(r or{error=tostring(why)})or{error=tostring(r)}end
end
if S.want.lobby_search then
if not lobby then out.lobby_search={error='lobby unavailable for this build'}
elseif now>=(S.search_at or 0)then
S.search_at=now+1
local ok,r,why=pcall(lobby.search);out.lobby_search=ok and(r or{error=tostring(why)})or{error=tostring(r)}
end
else S.search_at=nil end
if S.want.zones then
if not field or not field.zones_on()then out.zones={error='zones unavailable for this build'}
else
local z={}
for _,id in ipairs(S.zone_ids or{})do local ok,r=pcall(field.zones,id,now);if ok and r then z[#z+1]={entity=id,zones=r}end end
out.zones=z
end
end
if S.want.marks and due('marks')then
if not field then out.marks={error='marks unavailable for this build'}
else local ok,r,why=pcall(field.marks,60);out.marks=ok and(r or{error=tostring(why)})or{error=tostring(r)}end
end
if S.want.entities and due('entities')then
if not field then out.entities={error='entities unavailable for this build'}
else local ok,r,why=pcall(field.entities,S.entity_filter);out.entities=ok and(r or{error=tostring(why)})or{error=tostring(r)}end
end
if #skip>0 then out.skip=table.concat(skip,',')end
if now>=S.status_at then
S.status_at=now+1
if pool then local ok,pl=pcall(pool.current_planet);if ok then out.planet=pl end end
out.status=events.status()
local b,why=events.build()
local reads,fails,_,invalidations=events.read_stats()
local calls,cfails=player.stats()
out.hub={build=b,reason=why,reads=reads,read_failures=fails,getter_calls=calls,getter_failures=cfails,
region_invalidations=invalidations,aborted_steps=S.aborted or 0}
end
return out
end
function L.shutdown()return true end
return L
]==],
}
local TRUST={manifest=[==[
{"issued":"2026-12-08T15:46:09Z","modules":[{"exports":[],"kind":"library","name":"hdh_profile","sha256":"fa511edda2c1e6fa90b5e69e8c16b12d4f27fe9a94d33ec6d965df6c525345ab","tier":"base"},{"exports":[],"kind":"library","name":"hdh_catalog","sha256":"59f6776589401fb14e2ebd5094b44db50050d28b6e180052729bd19974dd1336","tier":"base"},{"exports":[],"kind":"library","name":"hdh_events","sha256":"e7a56f67fb2e73a7eafaa02877c341fb210bd6c6581addf8ec6b0c8e0cd418e7","tier":"base"},{"exports":[],"kind":"library","name":"hdh_player","sha256":"53586cc45a8a82d06ab8e017e0933a825eccc28284b38e1eb2305d79a22e0ce3","tier":"base"},{"exports":[],"kind":"library","name":"hdh_tactical","sha256":"b7080f47415aca55e2ef01fe8454cca2cc8a515823536f201ad7fe7e734f8899","tier":"base"},{"exports":[],"kind":"library","name":"hdh_strikes","sha256":"64f3654b5de53e92f240c42265ac50235149125f60e1969fabb534dc05ca8ee0","tier":"base"},{"exports":[],"kind":"library","name":"hdh_pool","sha256":"89fbe54b0983a27cd406418621d328a7563e463d4fb174de3c9e26036a3f85aa","tier":"base"},{"exports":[],"kind":"library","name":"hdh_buffs","sha256":"76dd6f8b602ffda2b3e54af10b9d1b606fcb98f417a2a9f749d7cc6e4421e8b3","tier":"base"},{"exports":[],"kind":"library","name":"hdh_backpack","sha256":"8ff48cb214f10a9ae5e26c4ba94ff6f7efe5e103a7bff4aa9b34b5258f0d440f","tier":"base"},{"exports":[],"kind":"library","name":"hdh_lobby","sha256":"444ac2f581d655a73d416eaa4a61eaa25e1ab0b9085134ca6383829b5af31848","tier":"base"},{"exports":[],"kind":"library","name":"hdh_field","sha256":"f5a280b07c5335516597b2eecb30b0f7aa824eefebbf733a111d8ac11fb1dd36","tier":"base"},{"exports":["prepare","init","step","describe","shutdown"],"kind":"library","name":"hdh_main","sha256":"798f051a8c8fdc6975b161e5111366d52871f6a8f320caf1af7cb759b0ea8dd5","tier":"base"}],"publisher":"HD2Data","schema":1}]==],sig=[==[
e172ba1b07de0afebb944ab56045d23c73e06a5f8f5de2072d9f8df0d8ea72173a95dbcd7805fe66e9d6d32a3c0b74730a7ad0b5bd690541231c66f45a35d705]==]}
local OWNER = 'hd2data'
local DEFINE = {'hdh_profile', 'hdh_catalog', 'hdh_events', 'hdh_player', 'hdh_tactical', 'hdh_strikes', 'hdh_pool', 'hdh_buffs', 'hdh_lobby', 'hdh_backpack', 'hdh_field', 'hdh_main'}
local EVENT_NAMES = {'mission_started', 'mission_ended', 'entity_spawned', 'entity_damaged', 'entity_died',
    'entity_killed', 'player_fired', 'player_hit', 'player_damage_dealt', 'player_kill_credited', 'explosion',
    'bughole_destroyed', 'stratagem_called', 'stratagem_used', 'strike_started', 'strike_ended',
    'entity_zone_damaged', 'kill_attributed'}   -- 0.7
local LEASE = 3   -- seconds a player()/players() call keeps that feature alive

local LOG_PATH = nil
pcall(function()
    local root = os.getenv('LOCALAPPDATA')
    if root and root ~= '' then LOG_PATH = root .. '\\CowboyBingus\\Helldivers2\\Logs\\HD2DataHub.log' end
end)
local log_count, last_line = 0, nil
local function log(text)
    if not DEBUG or not LOG_PATH then return end
    text = tostring(text)
    if text == last_line or log_count > 2000 then return end
    last_line, log_count = text, log_count + 1
    pcall(function()
        local f = io.open(LOG_PATH, 'a'); if not f then return end
        f:write(os.date('%H:%M:%S ') .. 'G ' .. text .. '\n'); f:close()
    end)
end

local P = {state = 'wait', why = nil, owner = nil, future = nil, kind = nil, retry_at = 0, clock = 0, restarts = 0,
    def_index = 0, step_failures = 0, dt = 0, epoch = 0, in_mission = false, now = 0, status = {}, hub = nil,
    gone = {}, inbox = {}, want_key = nil, opts = {getters = true}, opts_dirty = true, describe = nil,
    player = nil, player_t = -1, players = nil, players_t = -1, lease = {}, frame = 0,
    stratagems = nil, catalog = nil, aim = nil, strikes = nil, strike_catalog = nil, enemy_pool = nil, buffs = nil, lobby = nil, lobby_search = nil, backpacks = nil,
    zones = {}, zone_ids = {}, marks = nil, entities = nil, entity_filter = nil}
local refresh_zone_ids   -- v0.7 (below)
local function set_state(state, why)
    if P.state ~= state or P.why ~= why then log(state .. (why and (' (' .. tostring(why) .. ')') or '')) end
    P.state, P.why = state, why
end
-- ------------------------------------------------------------ plain data -> handles (copies in the game VM)
local Position = {}
Position.__index = Position
function Position.unpack(p) return p.x, p.y, p.z end
function Position.copy(p) return {x = p.x, y = p.y, z = p.z} end
function Position.distance(p, o)
    if type(o) ~= 'table' then return nil end
    local dx, dy, dz = (p.x or 0) - (o.x or 0), (p.y or 0) - (o.y or 0), (p.z or 0) - (o.z or 0)
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end
function Position.vector3(p)
    local SR = rawget(_G, 'stingray')
    if SR and SR.Vector3 then return SR.Vector3(p.x, p.y, p.z) end
    return nil
end
Position.__tostring = function(p) return string.format('(%.2f, %.2f, %.2f)', p.x or 0, p.y or 0, p.z or 0) end
local Entity = {}
Entity.__index = Entity
-- valid until the entity leaves the game's health table or its mission ends
function Entity:is_valid() return self.epoch == P.epoch and not P.gone[self.id] end
function Entity:is_enemy() return self.enemy end
function Entity:is_player_avatar() return self.avatar end
function Entity:max_health() return self.mh end
function Entity:position() return self.pos end
function Entity:is(first, ...)
    if type(first) == 'table' then return first[self.semantic_id] == true end
    if first == self.semantic_id then return true end
    for i = 1, select('#', ...) do if select(i, ...) == self.semantic_id then return true end end
    return false
end
function Entity:describe()
    return {id = self.id, type = self.type, semantic_id = self.semantic_id, name = self.name,
        display_name = self.display_name, faction = self.faction, kind = self.kind, enemy = self.enemy,
        avatar = self.avatar, unit = self.unit, network_id = self.network_id, mission = self.epoch, valid = self:is_valid()}
end
local Player = {}
Player.__index = Player
function Player:is_local_player() return self.is_local end
function Player:describe() return {peer = self.peer, slot = self.slot, is_local = self.is_local} end
-- v0.3 strike handle: s:contains(pos, margin) tests the strike's envelope (circle or capsule, metres, xy only)
local Strike = {}
Strike.__index = Strike
local function seg_dist(px, py, ax, ay, bx, by)
    local dx, dy = bx - ax, by - ay
    local l2 = dx * dx + dy * dy
    local t = l2 > 0 and math.max(0, math.min(1, ((px - ax) * dx + (py - ay) * dy) / l2)) or 0
    local qx, qy = ax + t * dx - px, ay + t * dy - py
    return math.sqrt(qx * qx + qy * qy)
end
function Strike:contains(p, margin)
    local e = self.envelope
    if type(p) ~= 'table' or type(e) ~= 'table' or not p.x or not p.y then return nil end
    local r = (tonumber(e.radius) or 0) + (tonumber(margin) or 0)
    if e.shape == 'capsule' and e.a and e.b then return seg_dist(p.x, p.y, e.a.x, e.a.y, e.b.x, e.b.y) <= r end
    if e.center then local dx, dy = p.x - e.center.x, p.y - e.center.y; return dx * dx + dy * dy <= r * r end
    return nil
end
function Strike:describe()
    return {id = self.id, kind = self.kind, name = self.name, shape = self.shape, source = self.source, stratagem = self.stratagem}
end
local function revive(value)
    if type(value) ~= 'table' then return value end
    if value._p then value._p = nil; return setmetatable(value, Position) end
    if value._e then
        value._e = nil
        if value.pos then value.pos = revive(value.pos) end
        return setmetatable(value, Entity)
    end
    if value._pl then value._pl = nil; return setmetatable(value, Player) end
    for k, v in pairs(value) do if type(v) == 'table' then value[k] = revive(v) end end
    return value
end

-- ------------------------------------------------------------ subscriptions
local subs, lists, seq = {}, {}, 0
local known = {}
for _, name in ipairs(EVENT_NAMES) do known[name] = true end
local Subscription = {}
Subscription.__index = Subscription
local function rebuild(name)
    local fresh = {}
    for _, sub in pairs(subs) do if sub.event == name and sub.state == 'active' then fresh[#fresh + 1] = sub end end
    table.sort(fresh, function(a, b) if a.priority ~= b.priority then return a.priority > b.priority end return a.seq < b.seq end)
    lists[name] = #fresh > 0 and fresh or nil
end
function Subscription:unsubscribe() self.state = 'removed'; subs[self.key] = nil; rebuild(self.event); return self end
function Subscription:disable() if self.state == 'active' then self.state = 'disabled'; rebuild(self.event) end return self end
function Subscription:enable() if self.state == 'disabled' then self.state = 'active'; rebuild(self.event) end return self end
function Subscription:active() return self.state == 'active' end
function Subscription:describe()
    return {id = self.id, event = self.event, owner = self.owner, state = self.state, reason = self.reason, calls = self.calls, failures = self.failures}
end
local function subscribe(name, callback, opts)
    opts = type(opts) == 'table' and opts or {}
    local owner = tostring(opts.owner or 'anonymous')
    if type(name) ~= 'string' or not known[name] or type(callback) ~= 'function' then
        return setmetatable({event = name, owner = owner, state = 'rejected', reason = 'unknown event or callback',
            calls = 0, failures = 0, priority = 0, seq = 0}, Subscription)
    end
    local key = opts.id and (owner .. '|' .. name .. '|' .. tostring(opts.id)) or nil
    local sub = key and subs[key]
    if sub then
        sub.callback, sub.priority, sub.state, sub.consecutive = callback, opts.priority or 0, 'active', 0
        rebuild(name)
        return sub
    end
    seq = seq + 1
    key = key or ('#' .. seq)
    sub = setmetatable({id = seq, seq = seq, key = key, event = name, owner = owner, callback = callback,
        priority = tonumber(opts.priority) or 0, max_failures = tonumber(opts.max_failures) or 25, state = 'active',
        calls = 0, failures = 0, consecutive = 0}, Subscription)
    subs[key] = sub
    rebuild(name)
    return sub
end
local function dispatch(name, event)
    local list = lists[name]
    if not list then return end
    for i = 1, #list do
        local sub = list[i]
        if sub.state == 'active' then
            sub.calls = sub.calls + 1
            local ok, why = pcall(sub.callback, event)
            if ok then sub.consecutive = 0 else
                sub.failures, sub.consecutive = sub.failures + 1, sub.consecutive + 1
                if sub.failures <= 3 then log('callback ' .. sub.owner .. ' ' .. name .. ': ' .. tostring(why)) end
                if sub.max_failures > 0 and sub.consecutive >= sub.max_failures then
                    sub.state, sub.reason = 'failed', 'disabled after ' .. sub.consecutive .. ' consecutive failures'
                    rebuild(name)
                end
            end
        end
    end
end
-- what the native side must produce: subscribed events + leased features
local function want_key()
    local names = {}
    for name in pairs(lists) do names[#names + 1] = name end
    for feature, t in pairs(P.lease) do if P.clock - t <= LEASE then names[#names + 1] = feature end end
    table.sort(names)
    return table.concat(names, ',')
end

-- ------------------------------------------------------------ link to the native owner
local function mdl3() return rawget(_G, 'MDL3') end
local function fail(why)
    set_state('failed', why)
    P.future, P.kind = nil, nil
    -- 0.6.5: 2 s, then 4, 8 .. 30 s for repeated failures; never given up
    P.retry_at = P.clock + math.min(30, 2 * 2 ^ math.min(P.restarts, 4))
end
local function call(fn,args,kind)
    local future,why=P.owner:call('hdh_main',fn,args)
    if not future then fail(kind .. ' refused: ' .. tostring(why)); return false end
    P.future, P.kind = future, kind
    return true
end
local function next_definition()
    P.def_index = P.def_index + 1
    local name = DEFINE[P.def_index]
    if not name then return call('prepare',mdl3().args(),'tune') end
    local future, why = P.owner:define_module(name, HOST[name])
    if not future then fail('define ' .. name .. ': ' .. tostring(why)); return false end
    P.future, P.kind = future, 'define'
    return true
end
local function handle_step(out)
    if type(out) ~= 'table' then return end
    -- 0.6.5: features the native side did not refresh this step (their rate, or a crowded step) keep their value
    local kept = {}
    if type(out.skip) == 'string' then for name in out.skip:gmatch('[%w_]+') do kept[name] = true end end
    if type(out.ms) == 'number' then P.step_ms = out.ms end
    if type(out.aborted) == 'number' then P.aborted = out.aborted end
    if out.phase and out.phase ~= 'ready' then set_state('unsupported', out.reason or ('native phase ' .. tostring(out.phase))); return end
    if type(out.epoch) == 'number' and out.epoch ~= P.epoch then P.epoch = out.epoch; P.gone = {}; P.strike_catalog = nil; P.enemy_pool = nil end
    if out.in_mission ~= nil then P.in_mission = out.in_mission == true end
    if type(out.now) == 'number' then P.now = out.now end
    if type(out.gone) == 'table' then for _, id in ipairs(out.gone) do P.gone[id] = true end end
    if type(out.status) == 'table' then P.status = out.status end
    if type(out.hub) == 'table' then P.hub = out.hub end
    if out.player ~= nil or P.lease.player then P.player = revive(out.player); P.player_t = P.clock end
    if out.players ~= nil or P.lease.players then P.players = revive(out.players); P.players_t = P.clock end
    if not kept.stratagems and (out.stratagems ~= nil or P.lease.stratagems) then P.stratagems = revive(out.stratagems) end
    if out.aim ~= nil or P.lease.aim then P.aim = revive(out.aim) end
    -- v0.5
    if not kept.buffs and (out.buffs ~= nil or P.lease.buffs) then P.buffs = revive(out.buffs) end
    -- v0.6
    if not kept.backpacks and (out.backpacks ~= nil or P.lease.backpacks) then P.backpacks = revive(out.backpacks) end
    if not kept.lobby and (out.lobby ~= nil or P.lease.lobby) then P.lobby = revive(out.lobby) end
    -- the native side refreshes a search at most once a second: keep the last list while the lease is live
    if out.lobby_search ~= nil then P.lobby_search = revive(out.lobby_search)
    elseif P.lease.lobby_search and P.clock - P.lease.lobby_search > LEASE then P.lobby_search = nil end
    if not kept.strikes and (out.strikes ~= nil or P.lease.strikes) then
        local list = revive(out.strikes)
        if type(list) == 'table' then for _, st in ipairs(list) do setmetatable(st, Strike) end end
        P.strikes = list
    end
    if type(out.enemy_pool) == 'table' then P.enemy_pool = revive(out.enemy_pool); P.enemy_pool_t = P.clock; P.lease.enemy_pool = nil end
    -- the ship moved: a cached prediction (or error) of the old planet is dropped
    if type(out.planet) == 'number' and P.enemy_pool and P.enemy_pool.planet ~= nil and P.enemy_pool.planet ~= out.planet
        and P.enemy_pool.planet ~= -1 then P.enemy_pool = nil end
    if type(out.strike_catalog) == 'table' and next(out.strike_catalog) ~= nil then P.strike_catalog = revive(out.strike_catalog); P.lease.strike_catalog = nil end
    if type(out.catalog) == 'table' then
        -- sent as an array; indexed here by stratagem type
        local byType = {}
        for _, d in ipairs(out.catalog) do if type(d) == 'table' and type(d.type) == 'number' then byType[d.type] = d end end
        P.catalog = byType; P.lease.stratagem_catalog = nil
    end
    -- v0.7
    if type(out.zones) == 'table' then
        if out.zones.error then P.zones_error = out.zones.error
        else for _, z in ipairs(out.zones) do if type(z) == 'table' and z.entity then P.zones[z.entity] = {t = P.clock, zones = revive(z.zones)} end end end
    end
    if not kept.marks and (out.marks ~= nil or P.lease.marks) then P.marks = revive(out.marks) end
    if not kept.entities and (out.entities ~= nil or P.lease.entities) then P.entities = revive(out.entities) end
    if type(out.ev) == 'table' then for _, item in ipairs(out.ev) do P.inbox[#P.inbox + 1] = item end end
end
local function step_args()
    local key = want_key()
    local want = nil
    if key~=P.want_key then want=key end
    local opts = nil
    if P.opts_dirty then opts=P.opts end
    return mdl3().args(P.dt,want,opts),key
end
local function drive(dt)
    dt = (type(dt) == 'number' and dt > 0 and dt < 1) and dt or 1 / 60
    P.clock, P.frame = P.clock + dt, P.frame + 1
    P.dt = math.min(P.dt + dt, 0.5)
    if next(P.zone_ids) ~= nil and P.frame % 30 == 0 then refresh_zone_ids() end   -- v0.7: expire zone leases
    local M3 = mdl3()
    if (P.state == 'ready' or P.state == 'linking') and (type(M3) ~= 'table' or M3.bridge_state ~= 'ready') then
        P.future, P.kind, P.owner = nil, nil, nil
        set_state('wait', 'MDL3 bridge ' .. tostring(type(M3) == 'table' and M3.bridge_state or 'missing'))
        return
    end
    if P.state == 'unsupported' then return end
    if P.state == 'wait' or P.state == 'failed' then
        if P.state == 'failed' then
            if P.clock < P.retry_at then return end   -- 0.6.5: no restart limit (it stopped after 2 before)
            if P.owner and P.owner.state == 'active' then
                local f = P.owner:stop()
                if f then P.future, P.kind = f, 'stop'; P.restarts = P.restarts + 1; set_state('linking', 'restart') end
                return
            end
        end
        if type(M3) ~= 'table' then if P.clock > 30 then set_state('wait', 'MDL3 not found (needs MDL3 3.0.0-dev.9+)') end return end
        if M3.bridge_state ~= 'ready' or not M3.client then set_state('wait', 'MDL3 bridge ' .. tostring(M3.bridge_state)); return end
        if P.clock < P.retry_at then return end
        if not M3.args or not M3.client.trust_load or not M3.client.capabilities.signed_call then set_state('unsupported','needs MDL3 0.4.5 signed-call SDK');return end
        if P.trust_client~=M3.client then
            if #TRUST.sig~=128 then set_state('unsupported','signed Hub manifest required');return end
            local f,why=M3.client:trust_load(TRUST.manifest,TRUST.sig)
            if not f then return fail('trust: '..tostring(why))end
            P.future,P.kind=f,'trust';set_state('linking','trust');return
        end
        local owner, why = M3.client:open_owner(OWNER,{trusted=true})
        if not owner then P.retry_at = P.clock + 2; set_state('wait', 'owner: ' .. tostring(why)); return end
        P.owner, P.future, P.kind, P.def_index = owner, owner.ready, 'open', 0
        set_state('linking', 'owner')
        return
    end
    if P.future then
        local r = P.future:poll()
        if not r then return end
        local kind = P.kind
        P.future, P.kind = nil, nil
        if not r.ok then
            if kind == 'step' then
                P.step_failures = P.step_failures + 1
                -- a failed step that carried an enemy-pool request answers it with the error instead of asking again
                if P.lease.enemy_pool and P.want_key and P.want_key:find('enemy_pool', 1, true) then
                    P.lease.enemy_pool = nil
                    P.enemy_pool, P.enemy_pool_t = {error = 'step failed: ' .. tostring(r.code) .. ' ' .. tostring(r.message)}, P.clock
                end
                -- 0.6.5: a step out of host time (E_BUDGET) is not a failure: the native side carries its events to the
                -- next step and raises its own slice; the Hub stays 'ready'
                if r.code == 'E_BUDGET' then
                    P.step_failures = P.step_failures - 1
                    P.budget_steps = (P.budget_steps or 0) + 1
                    if P.budget_steps <= 5 or P.budget_steps % 100 == 0 then log('step out of host time (' .. P.budget_steps .. '), carried to the next step') end
                    return
                end
                log('step failed: ' .. tostring(r.code) .. ' ' .. tostring(r.message))
                if P.step_failures < 5 then return end
            end
            return fail(tostring(kind) .. ': ' .. tostring(r.code) .. ' ' .. tostring(r.message))
        end
        if kind=='trust'then P.trust_client=M3.client;set_state('wait','trust ready');return end
        if kind == 'open' or kind == 'define' then return next_definition() end
        if kind == 'tune' then return call('init',mdl3().args(),'init') end
        if kind == 'stop' then P.owner = nil; set_state('wait', 'restarting'); return end
        if kind == 'init' then
            local d = r.values and r.values[1]
            P.describe = type(d) == 'table' and d or nil
            if P.describe and P.describe.phase == 'unsupported' then set_state('unsupported', P.describe.reason); return end
            set_state('ready', P.describe and ('build ' .. tostring(P.describe.build) .. ' ' .. tostring(P.describe.status)) or nil)
            P.want_key, P.opts_dirty = nil, true
        elseif kind == 'step' then
            P.step_failures = 0
            handle_step(r.values and r.values[1])
        end
    end
    if P.state == 'ready' and not P.future then
        -- nobody wants anything: keep the mission state fresh at 4 Hz instead of stepping every frame
        if want_key() == '' and P.want_key == '' and P.clock < (P.idle_next or 0) then return end
        P.idle_next = P.clock + 0.25
        local args,key=step_args();if call('step',args,'step')then P.want_key=key;P.opts_dirty=false;P.dt=0 end
    end
end
local function deliver()
    local inbox = P.inbox
    if #inbox == 0 then return end
    P.inbox = {}
    for _, item in ipairs(inbox) do
        local name, event = item[1], revive(item[2])
        if name == 'strike_started' and type(event) == 'table' then setmetatable(event, Strike) end
        if type(event) == 'table' and type(event.entity_id) == 'number' and name == 'entity_spawned' then P.gone[event.entity_id] = nil end
        dispatch(name, event)
    end
end

-- ------------------------------------------------------------ public API (level 1)
local D = {version = VERSION, api = 1}
function D.state() return P.state, P.why end
function D.ready() return P.state == 'ready' end
function D.build()
    local d = P.describe or {}
    local h = P.hub or {}
    return {build = d.build, key = d.key, status = h.build or d.status, reason = h.reason or d.reason or P.why, hub = VERSION}
end
-- the local player (nil until the native side has produced it once; the call keeps it alive for LEASE seconds)
function D.player()
    P.lease.player = P.clock
    return P.player, P.clock - P.player_t
end
-- also call the ammo getters (game code) while leased: player().weapon (held) and, from 0.3, player().loadout.primary /
-- .secondary / .support (holstered too); without this they carry no ammo counts
function D.player_ammo()
    P.lease.player, P.lease.ammo = P.clock, P.clock
    return P.player
end
function D.players(detail)
    P.lease.players = P.clock
    if detail then P.lease.players_detail = P.clock end
    return P.players
end
-- v0.2: every player's stratagems (lease); the stratagem catalogue (static; fetched once, then cached); local aim (lease)
function D.stratagems()
    P.lease.stratagems = P.clock
    return P.stratagems
end
function D.stratagem_catalog(t)
    if not P.catalog then P.lease.stratagem_catalog = P.clock; return nil end
    if t == nil then return P.catalog end
    -- a number is a stratagem type (1..153) first, otherwise a stratagem ID; a string is the internal name
    if type(t) == 'number' and P.catalog[t] then return P.catalog[t] end
    for _, d in pairs(P.catalog) do if d.name == t or d.id == t then return d end end
    return nil
end
-- v0.3: live strikes (lease) and every strike setting of this build (static; fetched once, then cached)
function D.strikes()
    P.lease.strikes = P.clock
    return P.strikes
end
-- v0.4: predicted enemy pool of every mission on the current planet (computed once per request, then cached until
-- refresh=true or a mission change). First call returns nil; result {planet, missions, notes} or {error=reason}.
function D.enemy_pool(refresh)
    -- an error answer is kept 5 s, then asked again (menus and loading screens have no war data yet)
    if refresh or (P.enemy_pool and P.enemy_pool.error and P.clock - (P.enemy_pool_t or 0) > 5) then P.enemy_pool = nil end
    if not P.enemy_pool then P.lease.enemy_pool = P.clock; return nil end
    return P.enemy_pool, P.clock - (P.enemy_pool_t or P.clock)
end
function D.strike_catalog(key)
    if not P.strike_catalog then P.lease.strike_catalog = P.clock; return nil end
    if key == nil then return P.strike_catalog end
    if P.strike_catalog[key] then return P.strike_catalog[key] end
    for _, s in pairs(P.strike_catalog) do if s.name == key then return s end end
end
-- v0.5 (leases): boosters + status effects of every player; the current lobby; lobby-browser results (exist only after
-- the local player started a quickplay / SOS search). Lobby ids are per-session opaque handles; join tokens, country and
-- location are never exposed.
function D.buffs() P.lease.buffs = P.clock; return P.buffs end
-- v0.6: every player's worn backpack {{peer, slot, is_local, name, backpack = {entity, type, fill, ...}}} (lease)
function D.backpacks() P.lease.backpacks = P.clock; return P.backpacks end
function D.lobby() P.lease.lobby = P.clock; return P.lobby end
function D.lobby_search() P.lease.lobby_search = P.clock; return P.lobby_search end
-- v0.7 ------------------------------------------------------------------------------------------------------------
-- D.zones(entity): the damageable zones of one entity {{index, hash, name, health, max, destroyed}} (a lease per
-- entity, at most 16 at once; first call nil). Entity id or an entity handle (e.entity from an event).
local ZONE_IDS = 16
refresh_zone_ids = function()
    local list = {}
    for id, t in pairs(P.zone_ids) do if P.clock - t <= LEASE then list[#list + 1] = id else P.zone_ids[id] = nil; P.zones[id] = nil end end
    table.sort(list)
    local key = table.concat(list, ',')
    if key ~= P.zone_key then P.zone_key = key; P.opts.zones = list; P.opts_dirty = true end
end
function D.zones(entity)
    local id = type(entity) == 'table' and (entity.id or entity.entity) or entity
    if type(id) ~= 'number' then return nil, 'entity id' end
    if not P.zone_ids[id] then
        local n = 0; for _ in pairs(P.zone_ids) do n = n + 1 end
        if n >= ZONE_IDS then return nil, 'at most 16 entities at once' end
    end
    P.zone_ids[id] = P.clock; P.lease.zones = P.clock
    refresh_zone_ids()
    if P.zones_error then return nil, P.zones_error end
    local z = P.zones[id]
    return z and z.zones or nil
end
-- D.marks(): entities marked with Q (any player), newest first: {entity, type, name, enemy, marked_at, age, position, health}
function D.marks() P.lease.marks = P.clock; return P.marks end
-- D.entities(filter): sentries / emplacements / vehicles / drones (default) or {kinds = {'enemy_turret', 'enemy', ...},
-- near = position, radius = m, max = n}: {entity, kind, name, health, health_max, life, position, ammo, weapons}
function D.entities(filter)
    P.lease.entities = P.clock
    if type(filter) == 'table' then
        local f = {}
        if type(filter.kinds) == 'table' then f.kinds = {}; for _, k in ipairs(filter.kinds) do f.kinds[#f.kinds + 1] = tostring(k) end end
        if type(filter.near) == 'table' then
            local x, y, z = filter.near.x or filter.near[1], filter.near.y or filter.near[2], filter.near.z or filter.near[3]
            if type(x) == 'number' and type(y) == 'number' and type(z) == 'number' then f.near = {x = x, y = y, z = z} end
        end
        if type(filter.radius) == 'number' then f.radius = filter.radius end
        if type(filter.max) == 'number' then f.max = filter.max end
        local key = (f.kinds and table.concat(f.kinds, ',') or '') .. '|' .. (f.near and string.format('%.0f,%.0f,%.0f', f.near.x, f.near.y, f.near.z) or '')
            .. '|' .. tostring(f.radius) .. '|' .. tostring(f.max)
        if key ~= P.entity_key then P.entity_key = key; P.opts.entities = f; P.opts_dirty = true end
    end
    return P.entities
end
function D.aim()
    P.lease.aim = P.clock
    return P.aim
end
function D.mission() return {in_mission = P.in_mission, epoch = P.epoch, now = P.now} end
function D.on(name, callback, opts) return subscribe(name, callback, opts) end
function D.events() local r = {}; for i, n in ipairs(EVENT_NAMES) do r[i] = n end; return r end
function D.event_status() return P.status end
function D.subscriptions() local r = {}; for _, s in pairs(subs) do r[#r + 1] = s:describe() end; return r end
-- set_option('getters', false): never call game code (ammo counts then stay nil)
function D.set_option(key, value)
    if key == 'getters' then P.opts.getters = value and true or false; P.opts_dirty = true; return true end
    return false
end
-- 0.6.5: refresh rate of an optional feature, in Hz (nil = the default). Defaults: stratagems 10, strikes 10,
-- buffs 4, backpacks 5, lobby 4; player / players / aim / events every step. Several mods: the highest rate wins.
local RATE_FEATURES = {stratagems = true, strikes = true, buffs = true, backpacks = true, lobby = true, marks = true, entities = true}
local rate_requests = {}
function D.set_rate(feature, hz, owner)
    if not RATE_FEATURES[feature] then return false, 'unknown feature' end
    if hz ~= nil and (type(hz) ~= 'number' or hz ~= hz or hz < 0 or hz > 240) then return false, 'hz: 0 .. 240 or nil' end
    owner = tostring(owner or 'default')
    rate_requests[feature] = rate_requests[feature] or {}
    rate_requests[feature][owner] = hz
    local rates = {}
    for f, by in pairs(rate_requests) do
        local best = nil
        for _, v in pairs(by) do if best == nil or v > best then best = v end end
        if best ~= nil then rates[f] = best end
    end
    P.opts.rates = rates; P.opts_dirty = true
    return true
end
function D.diagnostics()
    return {state = P.state, why = P.why, hub = P.hub, describe = P.describe, want = P.want_key, frames = P.frame,
        restarts = P.restarts, step_failures = P.step_failures, budget_steps = P.budget_steps or 0,
        step_ms = P.step_ms, aborted_steps = P.aborted or 0, rates = P.opts.rates}
end
rawset(_G, 'HD2Data', D)

-- ------------------------------------------------------------ game callbacks
local previous_update, previous_shutdown = update, shutdown
local retired, errors = false, 0
local my_update
local function frame(dt)
    drive(dt)
    deliver()
end
local function after(dt, ok, ...)
    if not ok then retired = true; error((...), 0) end
    local good, why = pcall(frame, dt)
    if not good then
        -- 0.6.5: the Hub never retires itself (it did after 20 frame errors); the log keeps the first 20, then every 500th
        errors = errors + 1
        if errors <= 20 or errors % 500 == 0 then log('frame error (' .. errors .. '): ' .. tostring(why)) end
    end
    return ...
end
my_update = function(dt, ...)
    if retired then if type(previous_update) == 'function' then return previous_update(dt, ...) end return end
    if type(previous_update) ~= 'function' then return after(dt, true) end
    return after(dt, pcall(previous_update, dt, ...))
end
update = my_update
shutdown = function(...)
    retired = true
    if P.owner and P.owner.state == 'active' then pcall(P.owner.stop, P.owner) end
    P.state = 'stopped'
    if update == my_update then update = previous_update end
    if rawget(_G, 'HD2Data') == D then rawset(_G, 'HD2Data', nil) end
    if type(previous_shutdown) == 'function' then return previous_shutdown(...) end
end
log(VERSION .. ' loaded (' .. tostring(_VERSION) .. ')')
