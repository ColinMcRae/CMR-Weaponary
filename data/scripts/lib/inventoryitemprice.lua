package.path = package.path .. ";data/scripts/lib/?.lua"
include ("utility")
include ("weapontypeutility")
local FighterUT = include ("fighterutility")



-- type
local valueWeights = {}
valueWeights[WeaponType.ChainGun] = 0.3
valueWeights[WeaponType.Bolter] = 0.3
valueWeights[WeaponType.PulseCannon] = 0.1

valueWeights[WeaponType.PointDefenseChainGun] = 0.5
valueWeights[WeaponType.PointDefenseLaser] = 1.5
valueWeights[WeaponType.AntiFighter] = 1.5

valueWeights[WeaponType.PlasmaGun] = 0.2 -- has very high damage. but slow projectiles
valueWeights[WeaponType.Laser] = 0.1

valueWeights[WeaponType.RocketLauncher] = 0.1
valueWeights[WeaponType.Cannon] = 0.1
valueWeights[WeaponType.RailGun] = 0.1
valueWeights[WeaponType.GaussCannon] = 0.1

valueWeights[WeaponType.LightningGun] = 0.15 -- electric damage is a drawback
valueWeights[WeaponType.TeslaGun] = 0.5 -- electric damage is a drawback, close range

valueWeights[WeaponType.RepairBeam] = 1 -- utility -> increased price
valueWeights[WeaponType.ForceGun] = 1

valueWeights[WeaponType.MiningLaser] = 1.1
valueWeights[WeaponType.RawMiningLaser] = 1.1
valueWeights[WeaponType.SalvagingLaser] = 1.1
valueWeights[WeaponType.RawSalvagingLaser] = 1.1
valueWeights[WeaponType.MiningBlaster] = 0.1


local rarityWeights = {}
rarityWeights[WeaponType.MiningLaser] = 0.1 -- rarity already affects these weapons a lot through efficiency etc.
rarityWeights[WeaponType.RawMiningLaser] = 0.1
rarityWeights[WeaponType.ForceGun] = 0.2
rarityWeights[WeaponType.PointDefenseChainGun] = 0.2
rarityWeights[WeaponType.PointDefenseLaser] = 0.4


local reachWeights = {}
reachWeights[WeaponType.SalvagingLaser] = 0.05 -- compensate low reach
reachWeights[WeaponType.RawSalvagingLaser] = 0.05 -- compensate low reach
reachWeights[WeaponType.MiningLaser] = 0.05
reachWeights[WeaponType.RawMiningLaser] = 0.05
reachWeights[WeaponType.TeslaGun] = 0.2

--[[ local oldArmedObjectPrice = ArmedObjectPrice
function ArmedObjectPrice(turret)
    local basePrice = oldArmedObjectPrice(turret)
    
    return basePrice / 10
end ]]

function ArmedObjectPrice(object)

    local type = WeaponTypes.getTypeOfItem(object) or WeaponType.ChainGun

    --local baseValue = math.sqrt(object.dps + 1) / (0.5 + object.slots / 2) * (valueWeights[type] or 1) * 5
    local baseValue = object.dps / (0.5 + object.slots / 2) * (valueWeights[type] or 1)
    local value = baseValue

    -- dps
    -- + shield / hull dmg multi -> +50% each
    -- multiplier of 1 is normal though - so substract 1
    value = value + baseValue * (object.shieldDamageMultiplier - 1) * 0.05
    value = value + baseValue * (object.hullDamageMultiplier - 1) * 0.05

    -- shield pen -> 100% -> doubled price (but only for hull damage, shield is irrelevant here)
    value = value + (baseValue * object.hullDamageMultiplier) * object.shieldPenetration

    -- bring mining beam damage up to par, only x0.25 since it's only vs. stone
    value = value + (baseValue * object.hullDamageMultiplier * object.stoneDamageMultiplier * 0.05)

    -- repair strength
    value = value + object.hullRepairRate / object.slots * 2.5
    value = value + object.shieldRepairRate / object.slots * 2.5

    -- force
    if type == WeaponType.ForceGun then
        value = value + object.holdingForce / 7500
    end

    -- reach
    value = value * object.reach * (reachWeights[type] or 1)

    -- efficiency
    local bestStoneEfficiency = math.max(object.stoneRawEfficiency, object.stoneRefinedEfficiency)
    value = value * (1 + bestStoneEfficiency * (1 + ((1.2 ^ object.material.value) - 1)))

    local bestMetalEfficiency = math.max(object.metalRawEfficiency, object.metalRefinedEfficiency)
    value = value * (1 + bestMetalEfficiency * (1 + ((1.1 ^ object.material.value) - 1) * 3))

    -- rocket launchers gain value if they fire seeker rockets
    if object.seeker then value = value * 2 end

    -- value = value * valueWeights[type] or 1

    -- rarity
    local added = math.max(0, (object.rarity.value) * (rarityWeights[type] or 0.1))
    value = value + value * added

    value = math.max(value, 100)

    return value
end