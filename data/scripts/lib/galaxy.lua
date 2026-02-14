package.path = package.path .. ";data/scripts/lib/?.lua"
package.path = package.path .. ";data/scripts/?.lua"

include("utility")
include("weapontype")

local shipVolumeInCenter = 4000


local weaponProbabilities = {}
--Tier 1
weaponProbabilities[WeaponType.ChainGun] =             {p = 2.5}
weaponProbabilities[WeaponType.PointDefenseChainGun] = {p = 1.0}
weaponProbabilities[WeaponType.MiningLaser] =          {p = 1.5}
weaponProbabilities[WeaponType.RawMiningLaser] =       {d = 0.85, p = 1.5}
weaponProbabilities[WeaponType.SalvagingLaser] =       {p = 1.0}
weaponProbabilities[WeaponType.RawSalvagingLaser] =    {d = 0.85, p = 1.0}
weaponProbabilities[WeaponType.Bolter] =               {d = 0.9,  p = 1.0}
--Tier 2 - advanced kinetic
weaponProbabilities[WeaponType.MiningBlaster] =        {d = 0.85, p = 1.2}
weaponProbabilities[WeaponType.ForceGun] =             {d = 0.85, p = 1.0}
weaponProbabilities[WeaponType.Cannon] =               {d = 0.8,  p = 2.0}
weaponProbabilities[WeaponType.RocketLauncher] =       {d = 0.78, p = 1.0}
--Tier 3 - basic energy
weaponProbabilities[WeaponType.Laser] =                {d = 0.75, p = 2.0}
weaponProbabilities[WeaponType.PulseCannon] =          {d = 0.75, p = 1.0}
weaponProbabilities[WeaponType.PointDefenseLaser] =    {d = 0.75, p = 1.0}
weaponProbabilities[WeaponType.AntiFighter] =          {d = 0.75, p = 2.0}
--Tier4 - Advanced energy
weaponProbabilities[WeaponType.PlasmaGun] =            {d = 0.7, p = 2.0}
weaponProbabilities[WeaponType.RepairBeam] =           {d = 0.65, p = 1.0}
weaponProbabilities[WeaponType.RailGun] =              {d = 0.6, p = 1.0}
weaponProbabilities[WeaponType.LightningGun] =         {d = 0.45, p = 2.0}
weaponProbabilities[WeaponType.TeslaGun] =             {d = 0.4, p = 2.0}
weaponProbabilities[WeaponType.GaussCannon] =          {d = 0.6, p = 1.5}

function Balancing_GetWeaponProbability(x, y)
    local distFromCenter = length(vec2(x, y)) / Balancing_GetMaxCoordinates()

    local probabilities = {}

    for t, specs in pairs(weaponProbabilities) do
        if not specs.d or distFromCenter < specs.d then
            probabilities[t] = specs.p
        end
    end

    return probabilities
end

-- returns the volume of an average ship in a sector, dependent on the position of the sector
function Balancing_GetSectorShipVolume(x, y)
    -- sectors near the center shall be have bigger ships in them

    local coords = vec2(x, y)

    local maxDist = Balancing_GetDimensions() / 2
    local dist = length(coords)

    if dist > maxDist then
        dist = maxDist
    end
    local linFactor = 1.0 - (dist / maxDist) -- range 0 to 1, 0 at the edge (not corner)
    local linFactorOverall = linFactor -- range 0 to 1, 0 at the edge (not corner)
    local linFactorOuter = math.min(1.0, math.max(0.0, 1.0 - (dist / 400))) -- range 0 to 1, 0 at 400
    local linFactorMid = math.min(1.0, math.max(0.0, 1.0 - (dist / 350))) -- etc

    local b = 150
    local q = 1000
    local loverall = 1000
    local louter = 2500
    local lmid = 2500

    local distFactor = linFactor * 3 + 1.0 -- range 1 to 4
    distFactor = math.pow(distFactor, 4) - 1 -- rise from 0 to 255

    local shipVolume = distFactor * (q / 255) -- flat in the beginning, more steep at the center
    shipVolume = shipVolume + linFactorOverall * loverall -- add a linear factor for the outer regions, so some progress is visible.
    shipVolume = shipVolume + linFactorOuter * louter -- add a linear factor for the inner regions, so the difficulty rises after the early game
    shipVolume = shipVolume + linFactorMid * lmid -- add a linear factor for the inner regions, so the difficulty rises after the early game

    shipVolume = shipVolume * (shipVolumeInCenter / (q + loverall + louter + lmid))

    shipVolume = shipVolume + b -- add a small basic factor so there are no ships with volume 0 in the outer regions

    return shipVolume
end

function Balancing_GetSectorStationVolume(x, y)
    return math.min(150000, Balancing_GetSectorShipVolume(x, y) * 500)
end

function Balancing_GetSectorWeaponDPS(x, y)
    local tech = Balancing_GetTechLevel(x, y)
    local dps = 25 + tech * 10
    
    return dps, tech
end
