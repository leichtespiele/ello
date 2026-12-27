--=============================================================
-- PS99Farm - CONFIG (plain, NOT obfuscated) + loadstring
-- Paste this whole block into your executor while in a PS99 map.
-- The config is set FIRST so the script picks it up on startup
-- (it merges getgenv().PS99Farm over its built-in defaults).
--=============================================================

getgenv().PS99Farm = {
    Farm = {
        Breakables     = true,    -- break coins/chests near the player      [ZeroFarm: Break coins and diamond piles = on]
        Radius         = 70,      -- only hit breakables within this many studs [ZeroFarm: Break radius = 70]
        HitDelay       = 0.2,     -- seconds between damage fires (human-ish)   [ZeroFarm: Tap pace = 0.2]
        FollowTarget   = true,    -- walk to the nearest breakable
        SingleTarget   = false,   -- true = only ever hit the closest one
    },
    -- Natural movement: one mover thread walks the character everywhere
    -- (breakables, items, objects, event entrance). No script teleports.
    Move = {
        Enabled        = true,    -- false = no script movement at all (remotes only)
        WalkSpeed      = 16,      -- studs/s for short legs (Roblox default)
        RunSpeed       = 26,      -- studs/s for legs longer than RunAfter
        RunAfter       = 40,      -- studs; run beyond this distance, walk below it
        UseHoverboard  = true,    -- ride the hoverboard on long legs when available
        HoverboardSpeed = 45,     -- studs/s while riding the hoverboard
        HoverboardPatterns = { "hoverboard" },
        WaypointJitter = 3,       -- studs an intermediate waypoint may be shifted
        WaypointTolerance = 5,    -- studs; waypoint counts as passed (heading-independent)
        Tolerance      = 3,       -- studs; close enough to count as arrived
        StuckTime      = 1.5,     -- seconds without progress before repathing
        MaxRepaths     = 4,       -- repaths before the goal is dropped
        Jump           = true,    -- jump when the path says so / when stuck
        ObjectRange    = 150,     -- studs; walk to event objects within this range
    },
    Collect = {
        Lootbags       = true,
        Orbs           = true,    -- orbs == diamond piles; ZeroFarm: Diamond piles first = on
        DiamondsFirst  = true,    -- [ZeroFarm: Break diamond piles first]
        OrbsFirst      = false,   -- collect orbs before lootbags (unused; orbs are polled by id)
        Delay          = 0.5,
        Range          = 120,     -- studs; only walk to collectibles within this range
    },
    Pets = {
        SendToTargets  = true,    -- [ZeroFarm: Send pets to the breakables = on]
        Amount         = 0,       -- 0 = all equipped pets
        PerBreakable   = 0,       -- 0 = all pets on one breakable
        EquipBest      = true,    -- [ZeroFarm: Equip best pets = on]
        StarterPet     = "Cat",   -- [ZeroFarm: starter pet]
    },
    Zones = {
        BuyNext        = false,   -- OFF: Christmas RNG focus (main-world zone buying)
        Delay          = 3,
    },
    Progression = {
        Rebirth        = false,   -- OFF: Christmas RNG focus (main-world rebirth)
        RebirthDelay   = 20,      -- seconds between rebirth attempts
    },
    Eggs = {
        Enabled        = false,   -- OFF: Christmas RNG focus (main-world egg hatching)
        Name           = "",      -- "" = best unlocked (ZeroFarm: Egg = Best unlocked)
        Amount         = 0,       -- 0 = all egg slots (ZeroFarm: Eggs per hatch = 0)
        Delay          = 8,       -- [ZeroFarm: Hatch every (s) = 8]
    },
    AntiCheat = {
        RateLimit      = 0.05,    -- min seconds between any two remote fires
        Jitter         = 0.3,     -- +/- fraction of random humanization on every delay
        AntiKick       = true,
        AntiAFK        = true,
    },
    Event = {
        Enabled        = true,    -- Christmas RNG event: roll, dice, stations
        WalkToEvent    = true,    -- walk to the event entrance instead of teleporting
        PortalPatterns = { "christmas", "rng", "event" }, -- lowercase parts of the event instance/portal name
        AutoRoll       = true,    -- click the on-screen Roll (dice) button
        RollDelay      = 0.2,     -- [ZeroFarm: Tap pace = 0.2]
        AutoDice       = true,    -- use Lucky Dice / Mega Lucky Dice when in bag
        DiceBuy        = true,    -- buy from the Dice Merchant    [ZeroFarm: Buy Dice Merchant & Auto Dice Buy]
        AutoCraft      = true,    -- craft dice when possible      [ZeroFarm: Auto-craft dice]
        BuyUpgrades    = true,    -- buy Christmas RNG Upgrade Tree [ZeroFarm: Buy Christmas RNG Upgrade Tree]
        BreakChests    = true,    -- open Luck & Mega Chests       [ZeroFarm: Auto-break Luck & Mega Chests]
        CollectStations = true,   -- claim pet-station loot
        -- button name patterns (lowercase, substring match) - tune after first run
        RollPatterns   = { "roll" },
        DicePatterns   = { "lucky dice", "mega lucky dice" },
        StationPatterns = { "collect", "claim" },
        UpgradePatterns = { "upgrade" },
        CraftPatterns  = { "craft" },
        ChestPatterns  = { "chest" },
        -- remote name patterns used to auto-detect event remotes in the Network folder
        RemotePatterns = {
            Upgrade = { "upgrade" },
            Dice    = { "dice" },
            Craft   = { "craft" },
            Chest   = { "chest" },
            Roll    = { "roll" },
        },
        RemoteDelay    = 5,       -- seconds between remote-based attempts
        -- humanized pacing: never the same order twice, random pauses, occasional standing around
        Humanize       = true,
        ActionGapMin   = 0.35,    -- seconds between two GUI actions
        ActionGapMax   = 1.2,
        IdleChance     = 0.25,    -- chance of a longer "not paying attention" pause after a batch
        IdleMin        = 1.5,
        IdleMax        = 5,
        CheckShop      = true,    -- occasionally open the shop / egg-chance panel to look at it
        ShopPatterns   = { "shop", "chances", "egg chance", "index" },
        ShopCheckMin   = 12,      -- seconds between two shop/chances glances
        ShopCheckMax   = 30,
    },
    -- ZeroFarm "rewards / extras" - GUI clicks matching these lowercase button-name patterns
    Extras = {
        Enabled       = true,
        Delay         = 3,        -- seconds between reward sweeps
        ClickGap      = 0.25,     -- human pause between two GUI clicks
        Rewards       = true,     -- Christmas RNG rewards (chests, presents, gift bags)
        Mail          = false,    -- OFF: main-world mail
        SeasonPass    = true,     -- Winter Pass rewards
        RankRewards   = false,    -- OFF: main-world rank quests
        Daily         = true,     -- daily Elf + login streak
        Events        = true,     -- ornament tree, secret rooms, evil santa, night sled, new year gifts
        Patterns      = {
            "claim all", "claimall", "claim reward", "claim rewards", "gift bag",
            "present", "luck chest", "mega chest", "winter pass", "season pass",
            "streak", "elf", "ornament", "workshop key", "secret room",
            "evil santa", "sled", "new year",
        },
    },
    Webhook = {
        Enabled = false,          -- set Url to post alerts (rare pet rolled, trade done, ...)
        Url     = "",
        Ping    = "",             -- e.g. "<@1322265091290300542>"
    },
    Boosts = {
        Enabled   = false,        -- OFF: main-world potions/fruits/enchants (Christmas RNG focus)
        Delay     = 6,
        UseItems  = true,         -- potions + fruits + enchants
        UseUltimate = true,
        Patterns  = { "potion", "fruit", "enchant", "tnt", "ultimate", "use all", "activate" },
    },
    Trading = {
        Enabled       = false,    -- OFF: main-world trading (Christmas RNG focus)
        Sender        = true,     -- accept incoming trades addressed to you
        AutoJoin      = false,
        Delay         = 45,       -- [ZeroFarm: check every 45 s]
        Patterns      = { "accept trade", "join trade" },
    },
}

-- Christmas RNG only (label; features are toggled per section above)
getgenv().PS99Farm.Mode = "Event"

--=============================================================
-- OBFUSCATED CODE (WeAreDevs) - only the code is obfuscated
--=============================================================
loadstring(game:HttpGet("https://raw.githubusercontent.com/leichtespiele/ello/main/PS99Farm.obfuscated.lua"))()
