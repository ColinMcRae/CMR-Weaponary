-- Scales shoudl be picked randomly.
-- coaxial - allows to generate coaxial turret at this size
-- numWeapons affects on size and used slots directly

local scales = {}

---------------
-------Tier 1--
---------------

scales[WeaponType.ChainGun] = {
    {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 1.5},
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.5},
    {size = 1.5, usedSlots = 3, numWeapons = 4, prefix = "Quad", turnSpeed = 1.5, coaxial = true},
}

scales[WeaponType.Bolter] = {    
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.5},    
    {size = 2.0, usedSlots = 4, numWeapons = 4, prefix = "Quad"},
}

scales[WeaponType.PointDefenseChainGun] = {
    {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 1.5}, 
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 2}, 
}

scales[WeaponType.PointDefenseLaser] = {
    {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 1.5}, 
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 2}, 
}

scales[WeaponType.Laser] = {    
    {size = 1.0, usedSlots = 2, numWeapons = 1, prefix = "", turnSpeed = 4.5},
    {size = 2.0, usedSlots = 4, numWeapons = 2, prefix = "Double", turnSpeed = 3.5},
    {size = 3.0, usedSlots = 6, numWeapons = 3, prefix = "Triple", turnSpeed = 3.0},
}

scales[WeaponType.MiningLaser] = {
    {size = 1.0, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 2},
    {size = 1.5, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.6},
    {size = 2.0, usedSlots = 3, numWeapons = 3, prefix = "Triple", turnSpeed = 1.3},
    {size = 2.5, usedSlots = 4, numWeapons = 4, prefix = "Quad", turnSpeed = 1.1},
}
scales[WeaponType.RawMiningLaser] = scales[WeaponType.MiningLaser]

scales[WeaponType.SalvagingLaser] = {
    {size = 1.0, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 2},
    {size = 1.5, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.6},
    {size = 2.0, usedSlots = 3, numWeapons = 3, prefix = "Triple", turnSpeed = 1.3},
    {size = 2.5, usedSlots = 4, numWeapons = 4, prefix = "Quad", turnSpeed = 1.1},
}
scales[WeaponType.RawSalvagingLaser] = scales[WeaponType.SalvagingLaser]
scales[WeaponType.MiningBlaster] = scales[WeaponType.SalvagingLaser]

scales[WeaponType.PlasmaGun] = {    
    {size = 2.0, usedSlots = 2, numWeapons = 1, prefix = "", turnSpeed = 1.3},
    {size = 2.5, usedSlots = 3, numWeapons = 2, prefix = "Double", turnSpeed = 1.0},
    {size = 3.0, usedSlots = 4, numWeapons = 3, prefix = "Triple", turnSpeed = 0.8},
}

scales[WeaponType.RocketLauncher] = {
    {size = 1.0, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 1.3},
    {size = 1.5, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.1},
    {size = 2.0, usedSlots = 3, numWeapons = 3, prefix = "Triple", turnSpeed = 1.0},
    {size = 2.5, usedSlots = 4, numWeapons = 4, prefix = "Quad", turnSpeed = 0.9},
}

scales[WeaponType.Cannon] = {
    {size = 1.5, usedSlots = 2, numWeapons = 1, prefix = "", turnSpeed = 1.0},
    {size = 2.0, usedSlots = 4, numWeapons = 2, prefix = "Double", turnSpeed = 0.9},
    {size = 3.0, usedSlots = 6, numWeapons = 3, prefix = "Triple", turnSpeed = 0.75},
    {size = 4.0, usedSlots = 8, numWeapons = 4, prefix = "Quad", turnSpeed = 0.55},    
}

scales[WeaponType.GaussCannon] = {
    {size = 1.5, usedSlots = 2, numWeapons = 1, prefix = "", turnSpeed = 1.0},
    {size = 2.0, usedSlots = 4, numWeapons = 2, prefix = "Double", turnSpeed = 0.9},
    {size = 3.0, usedSlots = 6, numWeapons = 3, prefix = "Triple", turnSpeed = 0.75},
    {size = 4.0, usedSlots = 8, numWeapons = 4, prefix = "Quad", turnSpeed = 0.55},    
}

scales[WeaponType.RailGun] = {
    {size = 2.0, usedSlots = 2, numWeapons = 1, prefix = "", turnSpeed = 1.0},
    {size = 3.0, usedSlots = 4, numWeapons = 2, prefix = "Double", turnSpeed = 0.9},    
    {size = 3.5, usedSlots = 5, numWeapons = 3, prefix = "Triple", turnSpeed = 0.75},
    {size = 4.0, usedSlots = 7, numWeapons = 4, prefix = "Quad", turnSpeed = 0.55},
}

scales[WeaponType.RepairBeam] = {
    {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = ""},
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double"},
    {size = 1.5, usedSlots = 3, numWeapons = 3, prefix = "Triple"},
}

scales[WeaponType.LightningGun] = {    
    {size = 1.5, usedSlots = 3, numWeapons = 1, prefix = ""},
    {size = 2.0, usedSlots = 4, numWeapons = 2, prefix = "Double"},
    {size = 3.0, usedSlots = 6, numWeapons = 3, prefix = "Triple", turnSpeed = 0.9},
    --dummy for cooaxial, add 1 to size and level
    {size = 3.5, usedSlots = 8, numWeapons = 4, prefix = "Quad", turnSpeed = 0.8},
}

scales[WeaponType.TeslaGun] = {    
    {size = 1.0, usedSlots = 3, numWeapons = 1, prefix = ""},
    {size = 1.5, usedSlots = 6, numWeapons = 2, prefix = "Double"},
    {size = 3.5, usedSlots = 9, numWeapons = 3, prefix = "Triple"},
}

scales[WeaponType.ForceGun] = {
    {size = 1.0, usedSlots = 2, numWeapons = 1, prefix = ""},
    {size = 2.0, usedSlots = 3, numWeapons = 2, prefix = "Double"}    
}

scales[WeaponType.PulseCannon] = {
    {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 1.4},
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.2},
    {size = 1.5, usedSlots = 3, numWeapons = 3, prefix = "Triple", turnSpeed = 1.0},
    {size = 2.0, usedSlots = 4, numWeapons = 4, prefix = "Quad", turnSpeed = 0.9},
}

scales[WeaponType.AntiFighter] = {
    {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = "", turnSpeed = 1.5}, 
    {size = 1.0, usedSlots = 2, numWeapons = 2, prefix = "Double", turnSpeed = 1.3},
}

-------------------------------
local function scaleWeaponDamage(turret, weapon)
    if not turret.coaxial then return end
    local coaxialDamageScale = turret.coaxial and 2 or 1

    if weapon.damage ~= 0 then
        weapon.damage = weapon.damage * coaxialDamageScale
    end

    if weapon.hullRepair ~= 0 then
        weapon.hullRepair = weapon.hullRepair * coaxialDamageScale
    end

    if weapon.shieldRepair ~= 0 then
        weapon.shieldRepair = weapon.shieldRepair * coaxialDamageScale
    end

    if weapon.selfForce ~= 0 then
        weapon.selfForce = weapon.selfForce * coaxialDamageScale
    end

    if weapon.otherForce ~= 0 then
        weapon.otherForce = weapon.otherForce * coaxialDamageScale
    end

    if weapon.holdingForce ~= 0 then
        weapon.holdingForce = weapon.holdingForce * coaxialDamageScale
    end

    local shotSizeFactor = 5

    if weapon.isProjectile then weapon.psize = weapon.psize * shotSizeFactor end
    if weapon.isBeam then weapon.bwidth = weapon.bwidth * shotSizeFactor end

    local increase = 0
    if type == WeaponType.MiningLaser or type == WeaponType.SalvagingLaser then        
        increase = 2
    else        
        increase = 1.4
    end

    weapon.reach = weapon.reach * increase
end

--{power = 1, dps = 1.0, suffix = "Low Power", distance = 1.0},
local function applyEnergyProfile(turret, rarity, powerProfile, numWeapons, recharge_time, shooting_time)
    local rechargeTime = recharge_time or 20
    local shootingTime = (shooting_time or 9) + rarity.value * 1.2 -- 11 .. 18    
    shootingTime = math.min(shootingTime, rechargeTime * 0.95) -- maximum 95% efficiency

    local numWeapons = numWeapons or 1
    local totalPower = powerProfile.power * numWeapons
    local giga = 1000
    local burst_fire_rate = powerProfile.burst or 1

    turret.maxHeat = totalPower * giga * rechargeTime
    turret.coolingRate = totalPower * giga
    turret.coolingType = CoolingType.BatteryCharge
    local efficiency = shootingTime / rechargeTime * 100    
    turret.heatPerShot = turret.coolingRate / turret.firingsPerSecond * 100 / efficiency * burst_fire_rate

    turret:addDescription("Energy Consumption: %.1f GW", totalPower)
    turret:addDescription("Energy Efficiency: %.1f%%", efficiency)

    return {totalPower = totalPower, efficiency = efficiency}
end

local function selectPowerProfile(powerStats, rand, tech)   
    local powerProfile = powerStats[rand:getInt(1, #powerStats)]

    if powerProfile.tech and powerProfile.tech > tech then
        powerProfile = powerStats[1]  -- Low Power
    end
    
    return powerProfile
end

local function applyStandardCooling(turret, rarity, numWeapons, burst_fire_rate, coolingTime, shootingTime)
    turret:updateStaticStats()
    local coolingTime = coolingTime or 20
    local shootingTime = (shootingTime or 10) + rarity.value
    shootingTime = math.min(shootingTime, coolingTime * 0.98) -- maximum 98% efficiency
    local maxHeat = 10
    local burst_fire_rate = burst_fire_rate or 1
    
    local coolingRate = maxHeat / coolingTime -- must be smaller than heating rate or the weapon will never overheat    
    
    local heatPerShot = coolingRate / turret.firingsPerSecond * coolingTime / shootingTime * burst_fire_rate

    turret.coolingType = CoolingType.Standard
    turret.maxHeat = maxHeat
    turret.heatPerShot = heatPerShot or 0
    turret.coolingRate = coolingRate or 0
end

function TurretGenerator.getScaleNew(type, rand)
    local scale = scales[type]
    if not scale then
        return  {size = 0.5, usedSlots = 1, numWeapons = 1, prefix = "No Scale"} -- mostly for debug
    end

    return scale[rand:getInt(1, #scale)]
end

--{size = 2.0, usedSlots = 3, numWeapons = 2, prefix = "Double"}
function TurretGenerator.scaleNew(turret, type, rand, weapon)
    local scale = TurretGenerator.getScaleNew(type, rand)
    local numWeapons = scale.numWeapons-- or 1
    local turnSpeedFactor = scale.turnSpeed or 1
    turret.coaxial = false

    if scale.coaxial then
        turret.coaxial = rand:test(0.25)    
    end
    
    scaleWeaponDamage(turret, weapon) -- do it before attach weapons
    TurretGenerator.attachWeapons(rand, turret, weapon, numWeapons)

    turret.size = scale.size
    turret.slots = scale.usedSlots
      
    -- projectile size
   
    turret.turningSpeed = lerp(turret.size, 0.5, 3, 1, 0.5) * rand:getFloat(0.8, 1.2) * turnSpeedFactor

    return scale
end

-- disable vanilla specialities
-- Probably, use it for energy profiles
function TurretGenerator.addSpecialties(rand, turret, type, customSpecialties, forbiddenSpecialties)
    return {}
end

local function giveCrew(turret, crew_type, dps)
    local requiredCrew = TurretGenerator.dpsToRequiredCrew(dps)
    local crew = Crew()
    crew:add(requiredCrew, CrewMan(crew_type))
    turret.crew = crew
end


function TurretGenerator.createWeaponPlaces(rand, numWeapons)
    if numWeapons == 1 then
        return vec3(0, 0, 0)

    elseif numWeapons == 2 then
        local case = rand:getInt(0, 1)
        local dist = rand:getFloat(0.4, 0.4)
        if case == 0 then
            return vec3(dist, 0, 0), vec3(-dist, 0, 0)
        else
            return vec3(0, dist + 0.2, 0), vec3(0, -dist + 0.2, 0)
        end

    elseif numWeapons == 3 then
        local case = rand:getInt(0, 1)
        if case == 0 then
            return vec3(0.4, 0, 0), vec3(0, 0.2, 0), vec3(-0.4, 0, 0)
        else
            return vec3(0.4, 0, 0), vec3(0, 0, 0), vec3(-0.4, 0, 0)
        end

    elseif numWeapons == 4 then
        return vec3(0.4, -0.2, 0), vec3(-0.4, 0.2, 0), vec3(0.4, 0.2, 0), vec3(-0.4, -0.2, 0)
    end
end

------------------------------------
------------------------------------
--------------------------------------
--------------- Kinetic turrets

function TurretGenerator.generateChaingunTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local weapon, mod = WeaponGenerator.generateChaingun(rand, dps, tech, material, rarity)

    local speciality = ""
    if mod then
        speciality = mod.subtype        
    end
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)    
    
    local properties = TurretGenerator.scaleNew(turret, WeaponType.ChainGun, rand, weapon)
    applyStandardCooling(turret, rarity, properties.numWeapons)    
    turret.title = string.format("%s %s %s", properties.prefix, speciality, weapon.name)    
    
    turret:updateStaticStats()
    return turret
end

function TurretGenerator.generateBolterTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()    
    local speciality = ""
    local burst_fire_rate = 1
    local weapon, mod = WeaponGenerator.generateBolter(rand, dps, tech, material, rarity)
    if mod then
        speciality = mod.subtype
        burst_fire_rate = mod.fire_rate or 1 
    end
  
    giveCrew(turret, CrewProfessionType.Gunner, dps)
            
    local scale = TurretGenerator.scaleNew(turret, WeaponType.Bolter, rand, weapon)
    applyStandardCooling(turret, rarity, scale.numWeapons, burst_fire_rate)

    turret.title = string.format("%s %s %s", scale.prefix, speciality, weapon.name)    
    turret.slotType = TurretSlotType.Armed
    
    turret:updateStaticStats()
    return turret
end


function TurretGenerator.generatePointDefenseChaingunTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    local weapon = WeaponGenerator.generatePointDefenseChaingun(rand, dps, tech, material, rarity)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.PointDefenseChainGun, rand, weapon)
        
    turret.title = string.format("%s %s", properties.prefix, weapon.name)
    applyStandardCooling(turret, rarity, properties.numWeapons)

    turret.slotType = TurretSlotType.PointDefense
    turret:updateStaticStats()

    return turret
end

-- todo: separate by reactive artillery and missile launchers
function TurretGenerator.generateRocketTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local name = "Reactive Artillery"
    local weapon = WeaponGenerator.generateRocketLauncher(rand, dps, tech, material, rarity)
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.RocketLauncher, rand, weapon)      
    applyStandardCooling(turret, rarity, properties.numWeapons, 1, 20, 10)

    turret.heatPerShot = turret.heatPerShot * 8

    turret.slotType = TurretSlotType.Armed
    turret.title = string.format("%s %s", properties.prefix, weapon.name)    
    turret:updateStaticStats()
    return turret
end

local function select_speciality(specialities)

end

function TurretGenerator.generateCannonTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local speciality = ""
    local burst_fire_rate = 1
    local weapon, mod = WeaponGenerator.generateCannon(rand, dps, tech, material, rarity)
    if mod then
        speciality = mod.subtype
        burst_fire_rate = mod.fire_rate or 1 
    end
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.Cannon, rand, weapon)  
    applyStandardCooling(turret, rarity, properties.numWeapons, burst_fire_rate)   
    
    turret.slotType = TurretSlotType.Armed
    turret.title = string.format("%s %s %s", properties.prefix, speciality, weapon.name)    

    turret:updateStaticStats()
    return turret
end




function TurretGenerator.generateAntiFighterTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()    
    local weapon = WeaponGenerator.generateAntiFighterGun(rand, dps, tech, material, rarity)
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.AntiFighter, rand, weapon)        
    
    turret.slotType = TurretSlotType.Armed
    turret.title = string.format("%s %s", properties.prefix, weapon.name)
    turret.slotType = TurretSlotType.PointDefense
    applyStandardCooling(turret, rarity, properties.numWeapons)
    turret:updateStaticStats()

    return turret
end

--------------- Mining/salvaging turret


function TurretGenerator.generateRawMiningTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local name = "Raw Mining turret"

    local weapon, powerProfile = WeaponGenerator.generateRawMiningLaser(rand, dps, tech, material, rarity)    

    local properties = TurretGenerator.scaleNew(turret, WeaponType.RawMiningLaser, rand, weapon)
    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons, 20, 15)

    giveCrew(turret, CrewProfessionType.Miner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, name)
    turret.slotType = TurretSlotType.Unarmed

    turret:updateStaticStats()
    return turret
end


function TurretGenerator.generateMiningTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
        
    local weapon, powerProfile = WeaponGenerator.generateMiningLaser(rand, dps, tech, material, rarity)

    local properties = TurretGenerator.scaleNew(turret, WeaponType.MiningLaser, rand, weapon)    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons, 20, 15)

    giveCrew(turret, CrewProfessionType.Miner, dps)    
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name) 
    turret.slotType = TurretSlotType.Unarmed

    return turret  
end

function TurretGenerator.generateSalvagingTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()

    local weapon, powerProfile = WeaponGenerator.generateSalvagingLaser(rand, dps, tech, material, rarity)
    
           
    local properties = TurretGenerator.scaleNew(turret, WeaponType.SalvagingLaser, rand, weapon)    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons, 20, 15)

    giveCrew(turret, CrewProfessionType.Miner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Unarmed

    return turret
end

function TurretGenerator.generateRawSalvagingTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    
    local weapon, powerProfile = WeaponGenerator.generateRawSalvagingLaser(rand, dps, tech, material, rarity)      
    
    
    local properties = TurretGenerator.scaleNew(turret, WeaponType.RawSalvagingLaser, rand, weapon)    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons, 20, 15)

    giveCrew(turret, CrewProfessionType.Miner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Unarmed

    return turret
end

function TurretGenerator.generateMiningBlasterTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()    
    local speciality = ""
    local burst_fire_rate = 1
    local weapon, powerProfile = WeaponGenerator.generateMiningBlaster(rand, dps, tech, material, rarity)
  
    giveCrew(turret, CrewProfessionType.Miner, dps)
            
    local properties = TurretGenerator.scaleNew(turret, WeaponType.RawSalvagingLaser, rand, weapon)
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons, 20, 15)
    

    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)    
    --turret.slotType = TurretSlotType.Unarmed
    turret.slotType = TurretSlotType.Armed
    
    turret:updateStaticStats()
    return turret
end

--------------- Energy turrets
function TurretGenerator.generateGaussTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local speciality = ""
    local burst_fire_rate = 1
    local weapon, powerProfile = WeaponGenerator.generateGaussCannon(rand, dps, tech, material, rarity)
        
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.GaussCannon, rand, weapon)  
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)
    
    turret.slotType = TurretSlotType.Armed
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name) 

    turret:updateStaticStats()
    return turret
end


function TurretGenerator.generateTeslaTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    

    local weapon, powerProfile = WeaponGenerator.generateTeslaGun(rand, dps, tech, material, rarity)        
    local properties = TurretGenerator.scaleNew(turret, WeaponType.TeslaGun, rand, weapon)
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Armed

    turret:updateStaticStats()
    return turret
end

function TurretGenerator.generateLightningTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local name = "Lightning gun"
        
    local weapon, powerProfile = WeaponGenerator.generateLightningGun(rand, dps, tech, material, rarity)            
    local properties = TurretGenerator.scaleNew(turret, WeaponType.LightningGun, rand, weapon)
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)
    
    giveCrew(turret, CrewProfessionType.Gunner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, name)
    turret.slotType = TurretSlotType.Armed

    return turret
end

function TurretGenerator.generateRailGunTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()

    local weapon, powerProfile = WeaponGenerator.generateRailGun(rand, dps, tech, material, rarity)

    local properties = TurretGenerator.scaleNew(turret, WeaponType.RailGun, rand, weapon)

    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Gunner, dps)

    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Armed

    turret:updateStaticStats()
    return turret
end


function TurretGenerator.generatePointDefenseLaserTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local weapon, powerProfile  = WeaponGenerator.generatePointDefenseLaser(rand, dps, tech, material, rarity)             

    local properties = TurretGenerator.scaleNew(turret, WeaponType.PointDefenseLaser, rand, weapon)    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Gunner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.PointDefense
    turret:updateStaticStats()

    return turret
end

function TurretGenerator.generateLaserTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()

    local weapon, powerProfile = WeaponGenerator.generateLaser(rand, dps, tech, material, rarity)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.Laser, rand, weapon)

    applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Gunner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Armed

    turret:updateStaticStats()
    return turret
end

function TurretGenerator.generatePlasmaTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    
    local weapon, powerProfile = WeaponGenerator.generatePlasmaGun(rand, dps, tech, material, rarity)
    
    local properties = TurretGenerator.scaleNew(turret, WeaponType.PlasmaGun, rand, weapon)    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Gunner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Armed

    return turret
end

function TurretGenerator.generatePulseTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()

    local weapon, powerProfile = WeaponGenerator.generatePulseCannon(rand, dps, tech, material, rarity)
    local properties = TurretGenerator.scaleNew(turret, WeaponType.PulseCannon, rand, weapon)

    applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Gunner, dps)
    turret.title = string.format("%s %s %s", properties.prefix, powerProfile.suffix, weapon.name)
    turret.slotType = TurretSlotType.Armed

    turret:updateStaticStats()
    return turret
end

function TurretGenerator.generateForceTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local name = "Force Gun"

    local powerStats = {
        {power = 1, dps = 1.0, suffix = "Low Power", distance = 1.0},
        {power = 5, dps = 1, suffix = "Standard", distance = 1.5},
    }

    local powerProfile = selectPowerProfile(powerStats, rand, tech)   
    local weapon = WeaponGenerator.generateForceGun(rand, dps, tech, material, rarity)
        
    
    local properties = TurretGenerator.scaleNew(turret, WeaponType.ForceGun, rand, weapon)    
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Engine, dps)
    turret.title = string.format("%s %s %s", properties.prefix, energyProfile.suffix, name)
    turret.slotType = TurretSlotType.Unarmed

    return turret
end

function TurretGenerator.generateRepairBeamTurret(rand, dps, tech, material, rarity, coaxialAllowed)
    local turret = TurretTemplate()
    local name = "Repair Beam"

    local powerStats = {
        {power = 1, dps = 1.0, suffix = "Low Power", distance = 1.0},
        {power = 5, dps = 1, suffix = "Standard", distance = 1.5},
    }

    local powerProfile = selectPowerProfile(powerStats, rand, tech)   
    local weapon = WeaponGenerator.generateRepairBeamEmitter(rand, dps, tech, material, rarity)
        
    
    local properties = TurretGenerator.scaleNew(turret, WeaponType.RepairBeam, rand, weapon)
    local energyProfile = applyEnergyProfile(turret, rarity, powerProfile, properties.numWeapons)

    giveCrew(turret, CrewProfessionType.Repair, dps)
    turret.title = string.format("%s %s %s", properties.prefix, energyProfile.suffix, name)
    turret.slotType = TurretSlotType.Unarmed

    return turret
end


-- Update generator functions

generatorFunction[WeaponType.ChainGun            ] = TurretGenerator.generateChaingunTurret
generatorFunction[WeaponType.PointDefenseChainGun] = TurretGenerator.generatePointDefenseChaingunTurret
generatorFunction[WeaponType.PointDefenseLaser   ] = TurretGenerator.generatePointDefenseLaserTurret
generatorFunction[WeaponType.Laser               ] = TurretGenerator.generateLaserTurret
generatorFunction[WeaponType.MiningLaser         ] = TurretGenerator.generateMiningTurret
generatorFunction[WeaponType.RawMiningLaser      ] = TurretGenerator.generateRawMiningTurret
generatorFunction[WeaponType.SalvagingLaser      ] = TurretGenerator.generateSalvagingTurret
generatorFunction[WeaponType.RawSalvagingLaser   ] = TurretGenerator.generateRawSalvagingTurret
generatorFunction[WeaponType.PlasmaGun           ] = TurretGenerator.generatePlasmaTurret
generatorFunction[WeaponType.RocketLauncher      ] = TurretGenerator.generateRocketTurret
generatorFunction[WeaponType.Cannon              ] = TurretGenerator.generateCannonTurret
generatorFunction[WeaponType.RailGun             ] = TurretGenerator.generateRailGunTurret
generatorFunction[WeaponType.RepairBeam          ] = TurretGenerator.generateRepairBeamTurret
generatorFunction[WeaponType.Bolter              ] = TurretGenerator.generateBolterTurret
generatorFunction[WeaponType.LightningGun        ] = TurretGenerator.generateLightningTurret
generatorFunction[WeaponType.TeslaGun            ] = TurretGenerator.generateTeslaTurret
generatorFunction[WeaponType.ForceGun            ] = TurretGenerator.generateForceTurret
generatorFunction[WeaponType.PulseCannon         ] = TurretGenerator.generatePulseTurret
generatorFunction[WeaponType.AntiFighter         ] = TurretGenerator.generateAntiFighterTurret
generatorFunction[WeaponType.GaussCannon         ] = TurretGenerator.generateGaussTurret
generatorFunction[WeaponType.MiningBlaster       ] = TurretGenerator.generateMiningBlasterTurret