
----------------------- Damage types

local function addAntiMatterDamage(weapon, factor)    
    factor = factor or 2

    -- add damagetype
    weapon.hullDamageMultiplier = factor
    weapon.shieldDamageMultiplier = 1.3
    weapon.damageType = DamageType.AntiMatter
end

function WeaponGenerator.addPhysicalDamage(weapon)
    weapon.damageType = DamageType.Physical
    weapon.hullDamageMultiplier = 1
end

function WeaponGenerator.addEnergyDamage(weapon)
    weapon.damageType = DamageType.Energy
    weapon.shieldDamageMultiplier = 1
end

local function addPlasmaDamage(weapon, factor)    
    factor = factor or 2

    -- add DamageType
    weapon.shieldDamageMultiplier = factor
    weapon.hullDamageMultiplier = 1.1
    weapon.damageType = DamageType.Plasma
end

function WeaponGenerator.addElectricDamage(weapon)
    -- add DamageType
    weapon.damageType = DamageType.Electric
    weapon.stoneDamageMultiplier = 0
    weapon.hullDamageMultiplier = 1
    weapon.shieldDamageMultiplier = 1
end

function WeaponGenerator.addFragmentDamage(weapon)
    -- special damagetype for all point defense weapons
    -- add DamageType
    weapon.damageType = DamageType.Fragments
    weapon.hullDamageMultiplier = 1
    weapon.shieldDamageMultiplier = 1
end

----------------
--------------- Helpers

local function setWeaponDps(weapon, params)    
    if type(params) ~= "table" then        
        local dps, fireDelay, reach, speed, damageFactor
        params = {
            dps = dps,
            fireDelay = fireDelay,
            reach = reach,
            speed = speed,
            damageFactor = damageFactor
        }
    end

    local dps          = params.dps
    local fireDelay    = params.fireDelay
    local reach        = params.reach
    local speed        = params.speed
    local damageFactor = params.damageFactor or 1.0

    weapon.damage       = dps * fireDelay * damageFactor
    weapon.fireDelay    = fireDelay    
    weapon.reach        = reach

    if weapon.isProjectile then        
        weapon.pvelocity    = speed
        weapon.pmaximumTime = reach / speed        
    else
        weapon.blength = reach
    end
   -- if weapon.isBeam then  end    

    --weapon.otherForce - not used. Will be for cooling efficiency

    return weapon
end


    ---TODO: merge applyKineticSubtype and applyEnergyProfile
    --Mod params
    -- prefix - string - name of mod
    -- tech - minimal tech level for modification
    -- damage_rate - damage multiplier
    -- fire_rate - change to burst_firerate
    -- explosive - Float, explosion radius
    -- armor_piercing - int, penetrated blocks
    -- velocity:float - Particle velocity modifier
local function applyKineticSubtype(weapon, mods, rand, tech)
    if not rand:test(0.5) then return
        { subtype = "" } 
    end
    
    if not mods then return nil end

    local mod = mods[rand:getInt(1, #mods)]
    if mod.tech and mod.tech > tech then return end

    -- Застосовуємо модифікації
    if mod.damage_rate then
        weapon.damage = weapon.damage * mod.damage_rate
    end
    if mod.distance then
        weapon.reach = weapon.reach * mod.distance
    end
    if mod.fire_rate then
        weapon.fireDelay = weapon.fireDelay / mod.fire_rate
    end
    if mod.velocity then
        weapon.pvelocity = weapon.pvelocity * mod.velocity
    end

    if mod.explosive then
        weapon.impactParticles = ImpactParticles.Explosion
        weapon.impactSound = 1
        weapon.impactExplosion = true
        weapon.explosionRadius = math.sqrt(weapon.damage * (mod.explosive or 5))
    end

    if mod.armor_piercing then
        weapon.blockPenetration = mod.armor_piercing
    end

    weapon.prefix = mod.subtype
    
    return mod
end

-- powerProfile fields description:
-- dps:float              - damage multiplier (affects weapon.damage, projectile size or beam width)
-- distance:float         - range multiplier (affects weapon.reach and beam length)
-- velocity:float         - projectile speed multiplier (projectile weapons only)
-- antimatter:number      - adds antimatter damage, value - hull damage factor
-- plasma:number          - Applies plasma damage, number - shileds damage factor
-- weapon_name:string     - overrides weapon.name
-- suffix:string          - weapon name prefix (weapon.prefix)
-- pcolor:color           - Particle color
-- burst:float        - Burst firerate

local function applyEnergyProfile(weapon, powerProfile)
    local dps_factor = powerProfile.dps or 1
    local distance_factor = powerProfile.distance or 1
    local velocity_factor = powerProfile.velocity or 1

    weapon.damage = weapon.damage * dps_factor
    weapon.reach  = weapon.reach * distance_factor

    if weapon.isProjectile then 
        weapon.psize            = weapon.psize * dps_factor
        weapon.pvelocity        = weapon.pvelocity * velocity_factor        
        weapon.pmaximumTime     = weapon.reach / weapon.pvelocity
    else
        weapon.blength = weapon.blength * distance_factor
        weapon.bwidth = weapon.bwidth * dps_factor
    end

    if powerProfile.antimatter then
        addAntiMatterDamage(weapon, powerProfile.antimatter)
    end 

    if powerProfile.plasma then
        addPlasmaDamage(weapon, powerProfile.plasma)
    end

    if powerProfile.weapon_name then
        weapon.name = powerProfile.weapon_name
    end

    if powerProfile.pcolor then
        weapon.pcolor = powerProfile.pcolor
    end

    if powerProfile.burst then
        weapon.fireDelay = weapon.fireDelay / powerProfile.burst       
    end

    weapon.prefix = powerProfile.suffix or ""
end


local function selectPowerProfile(powerStats, rand, tech)   
    local powerProfile = powerStats[rand:getInt(1, #powerStats)]

    if powerProfile.tech and powerProfile.tech > tech then
        powerProfile = powerStats[1]  -- Low Power
    end
    
    return powerProfile
end

--------------------------------------------------
--------------------Tier1-------------------------
--------------------------------------------------

function WeaponGenerator.generateBolter(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.name = "Autocannon /* Weapon Name*/"%_T
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.Bolter
    weapon.icon = "data/textures/icons/bolter.png"
    weapon.sound = "bolter"
    weapon.accuracy = 0.99 + rarity.value * 0.002

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(0.8, 1.0),
        reach =         rand:getFloat(1000, 1100),
        speed =         rand:getFloat(800, 1000),
        damageFactor =  1 + material.value * 0.25
    })
    weapon.prefix = "Standard"
    local mods = {        
        {subtype = "Explosive", explosive = 4},
        {subtype = "Armor Piercing", armor_piercing = rand:getInt(3, 5 + rarity.value)},
        {subtype = "Burst", fire_rate = 3},
        {subtype = "Long Range", damage_rate = 0.8, distance = 1.4},
    }

    WeaponGenerator.addPhysicalDamage(weapon)    
    weapon.pcolor = ColorHSV(rand:getFloat(0, 40), 1, 1)
    
    weapon.psize = 0.3
    if rand:test(0.05) then
        local shots = {2, 2, 2, 2, 2, 3, 4}
        weapon.shotsFired = shots[rand:getInt(1, #shots)]
        weapon.damage = weapon.damage * 1.5 / weapon.shotsFired
    end

    weapon.recoil = weapon.damage * 5
    local mod = applyKineticSubtype(weapon, mods, rand, tech)
    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    return weapon, mod
end

function WeaponGenerator.generateChaingun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.ChainGun
    weapon.icon = "data/textures/icons/chaingun.png"
    weapon.sound = "chaingun"
    weapon.name = "Chaingun"
    weapon.accuracy = 0.99 + rarity.value * 0.002
    weapon.damageType = DamageType.Physical
    weapon.impactParticles = ImpactParticles.Physical
    weapon.impactSound = 1
    weapon.psize = 0.1
    weapon.pcolor = ColorHSV(rand:getFloat(10, 60), 1, 1)

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(0.05, 0.1),
        reach =         rand:getFloat(680, 750),
        speed =         rand:getFloat(700, 800),
        damageFactor =  0.9
    })
    if rand:test(0.05) then
        local shots = {2, 2, 2, 2, 2, 3, 4}
        weapon.shotsFired = shots[rand:getInt(1, #shots)]
        weapon.damage = (weapon.damage * 1.5) / weapon.shotsFired
    end

    local mods = {                
        {subtype = "Armor Piercing", armor_piercing = rand:getInt(3, 5 + rarity.value)},        
        {subtype = "Long Range", damage_rate = 0.75, distance = 1.6, tech = 8},
    }
    local mod = applyKineticSubtype(weapon, mods, rand, tech)

    --only physical
    WeaponGenerator.addPhysicalDamage(weapon)    
    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    weapon.recoil = weapon.damage * 5
    
    return weapon, mod
end

----------------------------
function WeaponGenerator.generatePointDefenseChaingun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.ChainGun
    weapon.name = "Point Defense Cannon /* Weapon Name*/"%_T
    weapon.prefix = "Standart /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/point-defense-chaingun.png" -- previously minigun.png
    weapon.sound = "pd-chaingun"
    weapon.accuracy = 0.99 + rarity.value * 0.002
    weapon.damageType = DamageType.Fragments
    weapon.impactParticles = ImpactParticles.Physical
    weapon.impactSound = 1
    weapon.psize = 0.1
    weapon.pcolor = ColorHSV(rand:getFloat(10, 20), 1, 1)

    setWeaponDps(weapon, {
        dps =           120 + tech,
        fireDelay =     rand:getFloat(0.05, 0.1),
        reach =         rand:getFloat(400, 500),
        speed =         rand:getFloat(800, 900),
        damageFactor =  1
    })
    
    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    weapon.recoil = weapon.damage * 10
    return weapon
end

-- Just in case
function WeaponGenerator.generateAntiFighterGun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.AntiFighter
    weapon.name = "Flak /* Weapon Name */"%_T    
    weapon.prefix = "Anti-Fighter /* Weapon Prefix */"%_T
    weapon.icon = "data/textures/icons/anti-fighter-gun.png" -- previously flak.png
    weapon.sound = "flak"
    weapon.accuracy = 0.99 + rarity.value * 0.002
    weapon.damageType = DamageType.Fragments
    weapon.impactParticles = ImpactParticles.DustExplosion
    weapon.impactSound = 1
    weapon.deathExplosion = true
    weapon.timedDeath = true
    weapon.explosionRadius = 35
    weapon.psize = 0.3
    weapon.pcolor = ColorHSV(rand:getFloat(10, 60), 0.7, 1)

    local dps = 100 + tech

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(0.3, 0.4),
        reach =         rand:getFloat(400, 500),
        speed =         rand:getFloat(300, 400),
        damageFactor =  1
    })
            
    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    weapon.recoil = weapon.damage * 30
    return weapon
end

--reactive artillery + homing launcher
function WeaponGenerator.generateRocketLauncher(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()    
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.RocketLauncher

    local fireDelay = rand:getFloat(0.5, 1.5)
    local reach = rand:getFloat(2000, 2400)
    local damage = dps * fireDelay
    --weapon.pvelocity = rand:getFloat(150, 200) --its vanilla value
    --local existingTime = reach / weapon.pvelocity
    weapon.name = "Rocket Launcher /* Weapon Name*/"%_T
    weapon.prefix = "Launcher /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/rocket-launcher.png" -- previously missile-swarm.png
    weapon.sound = "launcher"
    weapon.accuracy = 0.978 + rarity.value * 0.004
    weapon.pshape = ProjectileShape.Rocket
    weapon.psize = 1

    weapon.damage = damage
    weapon.damageType = DamageType.Physical
    weapon.impactParticles = ImpactParticles.Explosion -- always explosive
    weapon.impactSound = 1
    weapon.impactExplosion = true


    weapon.pcolor = ColorHSV(rand:getFloat(220, 260), 1, 1)

    local mods = {                
        {subtype = "Armor Piercing", armor_piercing = rand:getInt(3, 5 + rarity.value)},        
        {subtype = "Heat seeker", damage_rate = 0.75, distance = 1.6, tech = 8},
    }
    
    local burst_rate = 7
    
    if rand:test(0.25) then
        weapon.seeker = true
        -- keep missiles slow
        setWeaponDps(weapon, {
            dps =           dps,
            fireDelay =     0.5,
            reach =         rand:getFloat(2000, 2100),
            speed =         rand:getFloat(350, 400),
            damageFactor =  (1.0 + material.value / 6) * burst_rate
        })
        
        weapon.pcolor = ColorHSV(rand:getFloat(220, 260), 1, 1) -- blue
        weapon.accuracy = 0.8
    else
        weapon.name = "Reactive Artillery /* Weapon Name*/"%_T
        weapon.prefix = "Reactive /* Weapon Prefix*/"%_T
        weapon.seeker = false

        setWeaponDps(weapon, {
            dps =           dps,
            fireDelay =     0.5,
            reach =         rand:getFloat(2400, 2600),
            speed =         rand:getFloat(600, 1000),
            damageFactor =  (1.5 + material.value / 6) * burst_rate
        })

        weapon.pcolor = ColorHSV(0, 1, 1) -- Red
    end
    weapon.pmaximumTime = weapon.reach / weapon.pvelocity

    if rand:test(0.1) then
        local shots = {2, 2, 2, 2, 2, 3, 4}
        weapon.shotsFired = shots[rand:getInt(1, #shots)]
        weapon.damage = (weapon.damage * 1.5) / weapon.shotsFired
    end

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    weapon.recoil = weapon.damage * 2
    weapon.explosionRadius = math.sqrt(weapon.damage * 2)

    return weapon, {subtype = "Standard"}
end

function WeaponGenerator.generateCannon(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.Cannon
    weapon.name = "Artillery /* Weapon Name*/"%_T
    weapon.icon = "data/textures/icons/cannon-shot.png" -- previously hypersonic-bolt.png
    weapon.sound = "cannon"
    weapon.accuracy = 0.976 + rarity.value * 0.004
    weapon.damageType = DamageType.Physical    
    WeaponGenerator.addPhysicalDamage(weapon) -- only physical
    weapon.pcolor = ColorHSV(rand:getFloat(5, 30), 0.9, 1) -- orange    
    weapon.psize = 0.8

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(3.0, 4.0),
        reach =         rand:getFloat(2150, 2250) * (1 + material.value * 0.03),
        speed =         rand:getFloat(600, 800),
        damageFactor =  3 + material.value * 0.2 -- x1.5 of basic damage. Better then low powered energy weapons
    })

    local mods = {
        {subtype = "Long range", damage_rate = 0.8,  distance = 1.5},        
        {subtype = "Burst", damage_rate = 1.1, fire_rate = 3},
        {subtype = "Explosive", explosive = 3},
        {subtype = "Armor Piercing", damage_rate = 1.1, armor_piercing = rand:getInt(3, 5 + rarity.value)},
    }    
    local mod = applyKineticSubtype(weapon, mods, rand, tech)    

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    weapon.recoil = weapon.damage * 5
    return weapon, mod
end

---------------------------------
----- Energy weapons-------------
---------------------------------

function WeaponGenerator.generateGaussCannon(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
       
    
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.Cannon
    weapon.name = "Gauss Cannon /* Weapon Name*/"%_T    
    weapon.icon = "data/textures/icons/cannon.png" -- previously hypersonic-bolt.png
    weapon.sound = "gauss"
    weapon.accuracy = 0.99 + rarity.value * 0.002
    weapon.damageType = DamageType.Physical
    weapon.impactParticles = ImpactParticles.Explosion
    weapon.impactSound = 1
    weapon.impactExplosion = true -- only for explosive mod
    WeaponGenerator.addPhysicalDamage(weapon) -- only physical
    weapon.pcolor = ColorHSV(rand:getFloat(5, 30), 0.9, 1) -- orange
    weapon.explosionRadius = math.sqrt(weapon.damage * 2)
    weapon.psize = 0.8

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(4.5, 5.1),
        reach =         rand:getFloat(2500, 2520),
        speed =         2500,
        damageFactor =  2.3
    })  
    -- new suggestion
    local powerStats = {
    {power = 5, dps = 1.0, suffix = "G1", distance = 1.0, tech = 20},
    {power = 10, dps = 1.4, suffix = "G2", distance = 1.0, tech = 25},
    {power = 10, dps = 1.3, suffix = "G2L", distance = 1.25, tech = 25},
    {power = 20, dps = 2.2, suffix = "G3", distance = 1.1, tech = 30},
    {power = 20, dps = 2.0, suffix = "G3B", distance = 1.1, burst = 6, tech = 30},
    {power = 20, dps = 1.9, suffix = "G3L", distance = 1.5, tech = 30},
    {power = 46, dps = 2.2, velocity = 1.1, suffix = "G-Anti", distance = 1.2,
        antimatter = 1.5 + rarity.value * 0.5 + material.value * 0.1,
        pcolor = ColorHSV(270, 1, 0.5), tech = 32},
    }

    local powerProfile = selectPowerProfile(powerStats, rand, tech)
    applyEnergyProfile(weapon, powerProfile) 
    
    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    weapon.recoil = weapon.damage * 5
    return weapon, powerProfile
end


----------------------------------------
----- Utility weapons-------------
----------------------------------------

function WeaponGenerator.generateRepairBeamEmitter(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()

    local fireDelay = 0.2 -- always the same with beams, does not really matter
    local reach = rand:getFloat(200, 300)

    weapon.fireDelay = fireDelay
    weapon.reach = reach
    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.Repair
    weapon.name = "Repair Beam /* Weapon Name*/"%_T
    weapon.prefix = "Repair /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/repair-beam.png" -- previously laser-heal.png
    weapon.sound = "repair"

    weapon.damageType = DamageType.Energy
    weapon.impactParticles = ImpactParticles.Energy
    if rand:test(0.5) then
        weapon.shieldRepair = dps * fireDelay
        weapon.bouterColor = ColorRGB(0.1, 0.2, 0.4)
        weapon.binnerColor = ColorRGB(0.2, 0.4, 0.9)
    else
        weapon.hullRepair = dps * fireDelay
        weapon.bouterColor = ColorARGB(0.5, 0, 0.5, 0)
        weapon.binnerColor = ColorRGB(1, 1, 1)

        weapon.shieldPenetration = 1
    end

    weapon.blength = weapon.reach
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4
    weapon.bshapeSize = 2
    weapon.bshape = BeamShape.Swirly

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    return weapon, {power = 5, dps = 1, suffix = "R1", distance = 1.0}
end

function WeaponGenerator.generateForceGun(rand, _, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()

    -- DO NOT CHANGE THIS VALUE unless you adjust the code in ServerShot.cpp
    -- Their physics is balanced around this firing frequency
    local fireDelay = 0.2

    local reach = rand:getFloat(450, 550)

    weapon.fireDelay = fireDelay
    weapon.reach = reach
    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.Tesla
    weapon.name = "Force Gun /* Weapon Name*/"%_T
    weapon.prefix = "Force /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/force-gun.png" -- previously echo-ripples.png
    weapon.sound = "force"
    weapon.material = material
    weapon.rarity = rarity
    weapon.tech = tech

    -- lerp from tech 1 to 52
    local techFactor = lerp(tech, 1, 52, 0, 1)

    -- lerp by rarity
    local rarityFactor = lerp(rarity.value, -2 --[[-2 on purpose so factor is never 0]], 5, 0, 1)
    local forceFactor = techFactor * rarityFactor

    local minimum = 1500 -- can hold a container okayish
    local maximum = 1500000 -- can hold a normal resource-asteroid okayish

    weapon.holdingForce = lerp(forceFactor, 0, 1, minimum, maximum)

    weapon.impactParticles = ImpactParticles.Energy
    weapon.blength = weapon.reach
    weapon.banimationSpeed = 1

    weapon.bouterColor = ColorHSV(40, 1, 0.1)
    weapon.binnerColor = ColorHSV(40, 0.3, 0.3)
    weapon.bwidth = 2.0
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4
    weapon.bshape = BeamShape.Straight

    return weapon, {power = 5, dps = 1, suffix = "F1", distance = 1.0}
end

----------------------------------------
----- Mining and salvaghing-------------
----------------------------------------

function WeaponGenerator.generateMiningLaser(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()
    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.MiningLaser
    weapon.name = "Mining Laser /* Weapon Name*/"%_T
    weapon.icon = "data/textures/icons/mining-laser.png"
    weapon.sound = "mining"
    weapon.damageType = DamageType.Energy
    weapon.smaterial = material
    weapon.stoneDamageMultiplier = WeaponGenerator.getStoneDamageMultiplier()
    weapon.stoneRefinedEfficiency = math.abs(0.15 + rand:getFloat(0, 0.015) + rarity.value * 0.015)
    weapon.bshape = BeamShape.Straight
    weapon.bouterColor = ColorRGB(0.1, 0.1, 0.1)
    weapon.binnerColor = ColorARGB(material.color.a * 0.9, material.color.r * 0.9, material.color.g * 0.9, material.color.b * 0.9)
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4
    weapon.recoil = 0

    setWeaponDps(weapon, {
        dps =           5,
        fireDelay =     0.2,
        reach =         rand:getFloat(400, 450),
        damageFactor =  1
    })

    local powerStats = {
        {power = 1, dps = 0.6, suffix = "M1", distance = 1.0},
        {power = 5, dps = 1, suffix = "M2", distance = 1.5, tech = 10},
        {power = 10, dps = 1.5, suffix = "M3", distance = 2.0, tech = 16},
        {power = 20, dps = 3, suffix = "M4", distance = 3.0, tech = 25},
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)
    
    WeaponGenerator.adaptMiningLaser(rand, weapon, tech, material, rarity)    
    return weapon, powerProfile
end

function WeaponGenerator.generateRawMiningLaser(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()
    weapon.appearanceSeed = rand:getInt()
    weapon.recoil = 0
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.MiningLaser
    weapon.name = "R-Mining Laser /* Weapon Name*/"%_T -- keep for legacy compatibility
    weapon.icon = "data/textures/icons/r-mining-laser.png"
    weapon.sound = "raw-mining"

    weapon.damageType = DamageType.Energy
    weapon.smaterial = material
    weapon.stoneDamageMultiplier = WeaponGenerator.getStoneDamageMultiplier()
    weapon.shieldDamageMultiplier = 0
    weapon.stoneRawEfficiency = math.abs(0.63 + rand:getFloat(0, 0.06) + rarity.value * 0.06)

    weapon.bshape = BeamShape.Straight
    weapon.bouterColor = ColorRGB(0.1, 0.1, 0.1)
    weapon.binnerColor = ColorARGB(material.color.a * 0.9, material.color.r * 0.9, material.color.g * 0.9, material.color.b * 0.9)
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4

    setWeaponDps(weapon, {
        dps =           5,
        fireDelay =     0.2,
        reach =         rand:getFloat(400, 450),
        damageFactor =  1
    })

    local powerStats = {
        {power = 1, dps = 0.6, suffix = "RM1", distance = 1.0},
        {power = 5, dps = 1, suffix = "RM2", distance = 1.5, tech = 10},
        {power = 10, dps = 1.5, suffix = "RM3", distance = 2.0, tech = 16},
        {power = 20, dps = 3, suffix = "RM4", distance = 3.0, tech = 25},
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)
    
    WeaponGenerator.adaptMiningLaser(rand, weapon, tech, material, rarity)
    return weapon, powerProfile
end

function WeaponGenerator.generateMiningBlaster(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.name = "Mining Blaster /* Weapon Name*/"%_T
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.MiningLaser
    weapon.icon = "data/textures/icons/bolter.png"
    weapon.sound = "bolter"
    weapon.accuracy = 1
    --weapon.damageType = DamageType.Energy
    weapon.damageType = DamageType.Physical
    weapon.pcolor = ColorARGB(1, material.color.r * 0.9, material.color.g * 0.9, material.color.b * 0.9)
    weapon.psize = 0.5
    weapon.stoneDamageMultiplier = 5
    weapon.shieldDamageMultiplier = 0.2
    weapon.smaterial = material
    weapon.stoneRawEfficiency = math.abs(0.63 + rand:getFloat(0, 0.06) + rarity.value * 0.06)

    --weapon.impactParticles = ImpactParticles.DustExplosion
    weapon.impactSound = 1
    weapon.impactExplosion = true
    weapon.explosionRadius = 50 + rarity.value * 25
    

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     2,
        reach =         rand:getFloat(1000, 1100),
        speed =         450,
        damageFactor =  0.2
    })

    if rand:test(0.1) then
        local shots = {2, 2, 2, 3, 3, 3, 4}
        weapon.shotsFired = shots[rand:getInt(1, #shots)]
        weapon.damage = weapon.damage * 1.5 / weapon.shotsFired
    end

    local powerStats = {        
        {power = 10, dps = 1, suffix = "MB-1", distance = 1.0, tech = 10},
        {power = 15, dps = 1.5, suffix = "MB-2", distance = 1.2, tech = 16},
        {power = 20, dps = 2, suffix = "MB-3", distance = 1.4, tech = 25},
        {power = 30, dps = 2, suffix = "MB-3L", distance = 2.3, tech = 25},
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)

    WeaponGenerator.adaptMiningLaser(rand, weapon, tech, material, rarity)
    weapon.recoil = weapon.damage * 5
    return weapon, powerProfile
end

function WeaponGenerator.generateSalvagingLaser(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()
    weapon.appearanceSeed = rand:getInt()
    weapon.recoil = 0
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.MiningLaser
    weapon.name = "Salvaging Laser /* Weapon Name*/"%_T
    weapon.icon = "data/textures/icons/salvage-laser.png" -- previously recycle.png
    weapon.sound = "salvaging"
    weapon.stoneDamageMultiplier = 0.01
    weapon.shieldDamageMultiplier = 0
    weapon.metalRefinedEfficiency = math.abs(0.12 + rand:getFloat(0, 0.01) + rarity.value * 0.015)
    weapon.bshape = BeamShape.Straight
    weapon.bouterColor = ColorRGB(0.1, 0.1, 0.5)
    weapon.binnerColor = ColorARGB(material.color.a * 0.9, material.color.r * 0.9, material.color.g * 0.9, material.color.b * 0.9)    

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     0.2,
        reach =         rand:getFloat(400, 450),
        damageFactor =  1.3
    })

    local powerStats = {
        {power = 1, dps = 0.7, suffix = "S1", distance = 0.8},
        {power = 5, dps = 0.9, suffix = "S2", distance = 1.2, tech = 10},
        {power = 10, dps = 1.3, suffix = "S3", distance = 1.4, tech = 16},
        {power = 20, dps = 1.45, suffix = "S4", distance = 1.8, tech = 25},
        {power = 36, dps = 2.0, suffix = "S-A", distance = 2.2, tech = 32, antimatter = 2 + rarity.value * 0.2 + material.value * 0.3 },
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    return weapon, powerProfile
end

function WeaponGenerator.generateRawSalvagingLaser(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()

    weapon.fireDelay = 0.2
    weapon.appearanceSeed = rand:getInt()
    weapon.recoil = 0
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.MiningLaser
    weapon.name = "R-Salvaging Laser /* Weapon Name*/"%_T
    weapon.prefix = "R-Salvaging /* Weapon Prefix*/"%_T  
    weapon.icon = "data/textures/icons/r-salvaging-laser.png"
    weapon.sound = "raw-salvaging"

    weapon.damageType = DamageType.Energy
    weapon.smaterial = material
    weapon.stoneDamageMultiplier = 0.01
    weapon.shieldDamageMultiplier = 0
    weapon.metalRawEfficiency = math.abs(0.45 + rarity.value * 0.09)

    weapon.blength = weapon.reach
    weapon.bshape = BeamShape.Straight
    weapon.bouterColor = ColorRGB(0.1, 0.1, 0.1)
    weapon.binnerColor = ColorARGB(material.color.a * 0.5, material.color.r * 0.5, material.color.g * 0.5, material.color.b * 0.5)
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     0.2,
        reach =         rand:getFloat(400, 450),
        damageFactor =  1.3
    })  

    local powerStats = {
        {power = 1, dps = 0.78, suffix = "RS1", distance = 0.8},
        {power = 5, dps = 0.9, suffix = "RS2", distance = 1.2, tech = 10},
        {power = 10, dps = 1.3, suffix = "RS3", distance = 1.4, tech = 16},
        {power = 20, dps = 1.45, suffix = "RS4", distance = 1.8, tech = 25},
        {power = 36, dps = 2.0, suffix = "RS-A", distance = 2.2, tech = 32, antimatter = 2 + rarity.value * 0.2 + material.value * 0.3 },
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)  

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    return weapon, powerProfile
end


-- for now, its totally vanilla
function WeaponGenerator.generateLightningGun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()

    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = false
    weapon.appearance = WeaponAppearance.Tesla
    weapon.name = "Lightning Gun /* Weapon Name*/"%_T
    weapon.prefix = "Lightning /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/lightning-gun.png" -- previously lightning-branches.png
    weapon.sound = "lightning"
    weapon.accuracy = 0.99 - rand:getFloat(0, 0.03)

    weapon.damage = damage
    weapon.damageType = DamageType.Electric
    weapon.impactParticles = ImpactParticles.Energy
    weapon.stoneDamageMultiplier = 0
    weapon.impactSound = 1

    -- 100 % chance for electric damage
    WeaponGenerator.addElectricDamage(weapon)
    weapon.bshape = BeamShape.Lightning
    weapon.bwidth = 0.5
    weapon.bauraWidth = 3
    weapon.banimationSpeed = 0
    weapon.banimationAcceleration = 0
    weapon.bshapeSize = 13

    -- shades of blue
    weapon.bouterColor = ColorHSV(rand:getFloat(180, 260), rand:getFloat(0.5, 1), rand:getFloat(0.1, 0.5))
    weapon.binnerColor = ColorHSV(rand:getFloat(180, 260), 1, 1)

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(1, 2.5),
        reach =         rand:getFloat(1800, 1900),
        damageFactor =  2
    })

    local powerStats = {
        {power = 1, dps = 1, suffix = "L1"},
        {power = 5, dps = 1.3, suffix = "L2", tech = 10},
        {power = 10, dps = 1.8, suffix = "L3", distance = 1.2, tech = 20},
        {power = 25, dps = 2.3, suffix = "L4", distance = 1.5, tech = 30},
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)  


    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    return weapon, powerProfile
end

function WeaponGenerator.generateTeslaGun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()   

    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.Tesla
    weapon.name = "Tesla Gun /* Weapon Name*/"%_T
    weapon.prefix = "Tesla /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/tesla-gun.png" -- previously lightning-frequency.png
    weapon.sound = "tesla"
    weapon.accuracy = 0.99 + rarity.value * 0.002

    weapon.damageType = DamageType.Electric
    weapon.impactParticles = ImpactParticles.Energy
    weapon.stoneDamageMultiplier = 0

    WeaponGenerator.addElectricDamage(weapon)

    weapon.bouterColor = ColorHSV(rand:getFloat(180, 260), rand:getFloat(0.5, 1), rand:getFloat(0.1, 0.5))
    weapon.binnerColor = ColorHSV(rand:getFloat(180, 260), 1, 1)
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4
    weapon.bshape = BeamShape.Lightning
    weapon.bshapeSize = 5
    weapon.recoil = 0
    

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(0.3, 0.6),
        reach =         rand:getFloat(780, 820),
        damageFactor =  3.5
    })

    local powerProfiles = {        
        {power = 5,  dps = 1.0, distance = 1.2, suffix = "T1"},
        {power = 10, dps = 1.5, distance = 1.5, suffix = "T2", tech = 20},
        {power = 20, dps = 2.0, distance = 2.0, suffix = "T3", tech = 24},
        {power = 38, dps = 3.0, distance = 1.8, suffix = "Arch", plasma = 2 + rarity.value * 0.2, tech = 27},
    }
    local powerProfile = selectPowerProfile(powerProfiles, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)  

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    
    return weapon, powerProfile
end


function WeaponGenerator.generatePointDefenseLaser(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()

    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.Laser
    weapon.name = "Point Defense Laser /* Weapon Name*/"%_T
    weapon.prefix = "Point Defense Laser /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/point-defense-laser.png" -- previously laser-gun.png and even older laser-blast.png
    weapon.sound = "pd-laser"
    weapon.bouterColor = ColorHSV(0, 1, rand:getFloat(0.1, 0.3))
    weapon.binnerColor = ColorHSV(0, 1, 1)
    weapon.bshape = BeamShape.Straight
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4
    
    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     0.2,
        reach =         rand:getFloat(400, 500),
        damageFactor =  0.4
    })    
    local powerStats = {
        {power = 3, dps = 1.0, suffix = "PDL1", distance = 1.0},
        {power = 5, dps = 1.4, suffix = "PDL2", distance = 1.2},
        {power = 12, dps = 1.8, suffix = "PDL3", distance = 1.3},
    }
    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)  

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    return weapon, powerProfile
end

-----------------------
-----------------------
-----------------------
-----------------------


function WeaponGenerator.generateLaser(rand, dps, tech, material, rarity)       
    local weapon = Weapon()
    weapon:setBeam()
    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = true
    weapon.appearance = WeaponAppearance.Laser
    weapon.name = "Laser /* Weapon Name*/"%_T
    weapon.prefix = "Laser /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/laser-gun.png" -- previously laser-blast.png
    weapon.sound = "laser"
    weapon.damageType = DamageType.Energy

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     0.2,
        reach =         rand:getFloat(1800, 1900),
        damageFactor =  1.8
    }) 
    weapon.bouterColor = ColorHSV(rand:getFloat(180, 210), 1, rand:getFloat(0.1, 0.3))
    weapon.binnerColor = ColorHSV(rand:getFloat(210, 240), 1, rand:getFloat(0.7, 1))
    weapon.bwidth = 0.5
    weapon.bauraWidth = 1
    weapon.banimationSpeed = 4

    local powerStats = {
        {power = 4, dps = 1.0, suffix = "L1"},
        {power = 6, dps = 1.2, suffix = "L2", tech = 15},
        {power = 18, dps = 1.6, suffix = "L3-D", tech = 17},        
        {power = 18, dps = 1.4, suffix = "L3-R", distance = 1.5, tech = 20},  
        {power = 22, dps = 1.6, suffix = "L3-OV", distance = 1.1, burst = 2, tech = 22},
        {power = 40, dps = 2, suffix = "P1", distance = 1.1, weapon_name = "Positron Beam", antimatter = 1.4 + rarity.value * 0.5, tech = 30},
        {power = 44, dps = 2.1, suffix = "P1-OV", distance = 1.4, burst = 2.5, weapon_name = "Positron Beam", antimatter = 1.4 + rarity.value * 0.5, tech = 30},
    }

    local powerProfile = selectPowerProfile(powerStats, rand, tech) 
    applyEnergyProfile(weapon, powerProfile)  

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    return weapon, powerProfile
end

function WeaponGenerator.generateRailGun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setBeam()

    weapon.appearanceSeed = rand:getInt()
    weapon.continuousBeam = false
    weapon.appearance = WeaponAppearance.RailGun
    weapon.name = "Railgun /* Weapon Name*/"%_T
    weapon.icon = "data/textures/icons/rail-gun.png" -- previously beam.png
    weapon.sound = "railgun"
    weapon.accuracy = 0.995 + rarity.value * 0.001

    weapon.damageType = DamageType.Physical
    weapon.impactParticles = ImpactParticles.Physical
    weapon.impactSound = 1
    weapon.blockPenetration = rand:getInt(3, 5 + rarity.value * 2)

    WeaponGenerator.addPhysicalDamage(weapon)
    weapon.shieldPenetration = 0.3

    weapon.blength = weapon.reach
    weapon.bshape = BeamShape.Straight
    weapon.bwidth = 0.5
    weapon.bauraWidth = 3
    weapon.banimationSpeed = 1
    weapon.banimationAcceleration = -2

    weapon.bouterColor = ColorHSV(50, rand:getFloat(0.5, 1), rand:getFloat(0.1, 0.5))
    weapon.binnerColor = ColorHSV(rand:getFloat(50, 60), 1, 1)

    -- TODO - normal - orange, plasma - lime
    -- TODO - make burst and long range

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(4.6, 5.0),
        reach =         rand:getFloat(1950, 2000),
        damageFactor =  2
    })  

    local powerStats = {
        {power = 10, dps = 1.0, suffix = "R1", tech = 20},
        {power = 20, dps = 1.5, suffix = "R2", tech = 25},
        {power = 32, dps = 2.0, suffix = "R2 Burst", burst = 5, tech = 28},
        {power = 42, dps = 2.5, suffix = "R3P", tech = 30, plasma = 1.5 + rarity.value / 2 },
    }

    local powerProfile = selectPowerProfile(powerStats, rand, tech)
    applyEnergyProfile(weapon, powerProfile)

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    weapon.recoil = weapon.damage * 4

    return weapon, powerProfile
end


function WeaponGenerator.generatePulseCannon(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()

    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.PulseCannon
    weapon.name = "Pulse Cannon /* Weapon Name*/"%_T
    weapon.prefix = "Pulse Cannon /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/pulsecannon.png"
    weapon.sound = "pulsecannon"
    weapon.accuracy = 0.995 + rarity.value * 0.001

    weapon.damage = damage
    weapon.damageType = DamageType.Physical
    weapon.impactParticles = ImpactParticles.Energy
    weapon.impactSound = 1

    weapon.psize = 0.2
    weapon.pmaximumTime = existingTime
    weapon.pvelocity = speed
    weapon.pcolor = ColorHSV(rand:getFloat(210, 240), 1, 1)

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     0.5,
        reach =         rand:getFloat(1450, 1520),
        speed =         2000,
        damageFactor =  1.0
    })

    local powerStats = {
        {power = 4, dps = 1, suffix = "P1", distance = 1.1, tech = 5},
        {power = 8, dps = 1.5, suffix = "P2", distance = 1.2, tech = 15},
        {power = 14, dps = 2, suffix = "P3", distance = 1.25, tech = 25},
        {power = 16, dps = 2.1, suffix = "P3-B", burst = 3, distance = 1.25, tech = 25},
    }
    
    local powerProfile = selectPowerProfile(powerStats, rand, tech)
    applyEnergyProfile(weapon, powerProfile)    

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    weapon.recoil = weapon.damage * 5

    return weapon, powerProfile
end

function WeaponGenerator.generatePlasmaGun(rand, dps, tech, material, rarity)
    local weapon = Weapon()
    weapon:setProjectile()
    weapon.appearanceSeed = rand:getInt()
    weapon.appearance = WeaponAppearance.PlasmaGun
    weapon.name = "Plasma Gun /* Weapon Name*/"%_T
    weapon.prefix = "Plasma /* Weapon Prefix*/"%_T
    weapon.icon = "data/textures/icons/plasma-gun.png" 
    weapon.sound = "plasma"
    weapon.accuracy = 0.9795 + rarity.value * 0.004

    weapon.damage = damage
    weapon.damageType = DamageType.Plasma
    weapon.impactParticles = ImpactParticles.Energy
    weapon.impactSound = 1
    weapon.pshape = ProjectileShape.Plasma

    weapon.psize = 0.8
    weapon.pmaximumTime = existingTime
    weapon.pvelocity = speed
    weapon.pcolor = ColorHSV(rand:getFloat(95, 140), 1, 1) -- green

    setWeaponDps(weapon, {
        dps =           dps,
        fireDelay =     rand:getFloat(1.3, 1.8),
        reach =         rand:getFloat(890, 910),
        speed =         rand:getFloat(300, 500),
        damageFactor =  2
    })

    --TODO make burst versions
    local powerStats = {
        {power = 5, dps = 1, suffix = "PL-1", distance = 1.2, plasma = 1.4, tech = 15},
        {power = 10, dps = 1.5, suffix = "PL-2", distance = 1.3, plasma = 1.6, tech = 20},
        {power = 20, dps = 2.2, suffix = "PL-3", distance = 1.45, plasma = 2, tech = 25},
        {power = 25, dps = 2.3, suffix = "PL-3-B", burst = 5, distance = 1.5, plasma = 2, tech = 25},
        {power = 38, dps = 3.2, velocity = 0.6, suffix = "PL-A", distance = 1.5, 
            antimatter = 1.5 + rarity.value * 0.5 + material.value * 0.1, 
            pcolor = ColorHSV(270, 1, 1), tech = 32}, -- set color to dark purple
    }

    local powerProfile = selectPowerProfile(powerStats, rand, tech)
    applyEnergyProfile(weapon, powerProfile)    

    WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)

    weapon.recoil = weapon.damage * 4

    return weapon, powerProfile
end


--sinusoidal-beam.png - possible for positron beam

-----------------------------------------------
-----------------------------------------------

-----------------------------------------------
function WeaponGenerator.getStoneDamageMultiplier()
    return 500
end

function WeaponGenerator.adaptWeapon(rand, weapon, tech, material, rarity)
    weapon.tech = tech
    weapon.material = material
    weapon.rarity = rarity

    local dpsFactor = 1 + rarity.value * 0.3 + material.value * 0.3    

    if weapon.damage ~= 0 then weapon.damage = weapon.damage * dpsFactor end
    if weapon.shieldRepair ~= 0 then weapon.shieldRepair = weapon.shieldRepair * dpsFactor end
    if weapon.hullRepair ~= 0 then weapon.hullRepair = weapon.hullRepair * dpsFactor end
end

function WeaponGenerator.adaptMiningLaser(rand, weapon, tech, material, rarity)
    weapon.tech = tech
    weapon.material = material
    weapon.rarity = rarity

    local dpsFactor = 1 + rarity.value * 0.6 + (material.value or 1) * 0.5 + tech * 0.05

    --weapon.reach = weapon.reach * dpsFactor
    if weapon.damage ~= 0 then weapon.damage = weapon.damage * dpsFactor end
end

------------------------
------------------------
------------------------

local generatorFunction = {}
generatorFunction[WeaponType.ChainGun            ] = WeaponGenerator.generateChaingun
generatorFunction[WeaponType.PointDefenseChainGun] = WeaponGenerator.generatePointDefenseChaingun
generatorFunction[WeaponType.PointDefenseLaser   ] = WeaponGenerator.generatePointDefenseLaser
generatorFunction[WeaponType.Laser               ] = WeaponGenerator.generateLaser
generatorFunction[WeaponType.MiningLaser         ] = WeaponGenerator.generateMiningLaser
generatorFunction[WeaponType.RawMiningLaser      ] = WeaponGenerator.generateRawMiningLaser
generatorFunction[WeaponType.SalvagingLaser      ] = WeaponGenerator.generateSalvagingLaser
generatorFunction[WeaponType.RawSalvagingLaser   ] = WeaponGenerator.generateRawSalvagingLaser
generatorFunction[WeaponType.PlasmaGun           ] = WeaponGenerator.generatePlasmaGun
generatorFunction[WeaponType.RocketLauncher      ] = WeaponGenerator.generateRocketLauncher
generatorFunction[WeaponType.Cannon              ] = WeaponGenerator.generateCannon
generatorFunction[WeaponType.RailGun             ] = WeaponGenerator.generateRailGun
generatorFunction[WeaponType.RepairBeam          ] = WeaponGenerator.generateRepairBeamEmitter
generatorFunction[WeaponType.Bolter              ] = WeaponGenerator.generateBolter
generatorFunction[WeaponType.LightningGun        ] = WeaponGenerator.generateLightningGun
generatorFunction[WeaponType.TeslaGun            ] = WeaponGenerator.generateTeslaGun
generatorFunction[WeaponType.ForceGun            ] = WeaponGenerator.generateForceGun
generatorFunction[WeaponType.PulseCannon         ] = WeaponGenerator.generatePulseCannon
generatorFunction[WeaponType.AntiFighter         ] = WeaponGenerator.generateAntiFighterGun
generatorFunction[WeaponType.GaussCannon         ] = WeaponGenerator.generateGaussCannon
generatorFunction[WeaponType.MiningBlaster       ] = WeaponGenerator.generateMiningBlaster

function WeaponGenerator.generateWeapon(rand, type, dps, tech, material, rarity)
    return generatorFunction[type](rand, dps, tech, material, rarity)
end
