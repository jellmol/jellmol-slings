Config = {}

Config.SlingItem = 'gun_sling'

Config.WeaponGroups = {
    [`GROUP_PISTOL`] = {
        requiresSling = false,
        bone = 24817,
        offset = vec3(-0.13, -0.16, -0.14),
        rotation = vec3(5.0, 62.0, 0.0),
        defaultAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 800 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 600 },
        },
        quickdrawAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 400 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 300 },
        },
    },
    [`GROUP_SMG`] = {
        requiresSling = true,
        bone = 24818,
        offset = vec3(0.05, -0.13, 0.01),
        rotation = vec3(0.0, 145.0, 0.0),
        defaultAnim = {
            equip = { dict = 'reaction@intimidation@1h', clip = 'intro', duration = 1200 },
            holster = { dict = 'reaction@intimidation@1h', clip = 'outro', duration = 1000 },
        },
        quickdrawAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 400 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 300 },
        },
    },
    [`GROUP_RIFLE`] = {
        requiresSling = true,
        bone = 24818,
        offset = vec3(0.05, -0.13, 0.01),
        rotation = vec3(0.0, 145.0, 0.0),
        defaultAnim = {
            equip = { dict = 'reaction@intimidation@1h', clip = 'intro', duration = 1200 },
            holster = { dict = 'reaction@intimidation@1h', clip = 'outro', duration = 1000 },
        },
        quickdrawAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 400 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 300 },
        },
    },
    [`GROUP_SHOTGUN`] = {
        requiresSling = true,
        bone = 24818,
        offset = vec3(0.05, -0.13, 0.01),
        rotation = vec3(0.0, 145.0, 0.0),
        defaultAnim = {
            equip = { dict = 'reaction@intimidation@1h', clip = 'intro', duration = 1200 },
            holster = { dict = 'reaction@intimidation@1h', clip = 'outro', duration = 1000 },
        },
        quickdrawAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 400 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 300 },
        },
    },
    [`GROUP_SNIPER`] = {
        requiresSling = true,
        bone = 24818,
        offset = vec3(0.05, -0.13, 0.01),
        rotation = vec3(0.0, 145.0, 0.0),
        defaultAnim = {
            equip = { dict = 'reaction@intimidation@1h', clip = 'intro', duration = 1500 },
            holster = { dict = 'reaction@intimidation@1h', clip = 'outro', duration = 1200 },
        },
        quickdrawAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 400 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 300 },
        },
    },
    [`GROUP_HEAVY`] = {
        requiresSling = true,
        bone = 24818,
        offset = vec3(-0.05, -0.13, -0.03),
        rotation = vec3(0.0, 145.0, 0.0),
        defaultAnim = {
            equip = { dict = 'reaction@intimidation@1h', clip = 'intro', duration = 1800 },
            holster = { dict = 'reaction@intimidation@1h', clip = 'outro', duration = 1400 },
        },
        quickdrawAnim = {
            equip = { dict = 'reaction@intimidation@cop@unarmed', clip = 'intro', duration = 500 },
            holster = { dict = 'reaction@intimidation@cop@unarmed', clip = 'outro', duration = 400 },
        },
    },
    [`GROUP_MELEE`] = {
        requiresSling = false,
        bone = 24818, -- SKEL_Spine3 (back)
        offset = vec3(0.05, -0.13, 0.01),
        rotation = vec3(0.0, 145.0, 0.0),
        defaultAnim = {
            equip = { dict = 'melee@holster', clip = 'unholster', duration = 500 },
            holster = { dict = 'melee@holster', clip = 'holster', duration = 400 },
        },
        quickdrawAnim = {
            equip = { dict = 'melee@holster', clip = 'unholster', duration = 250 },
            holster = { dict = 'melee@holster', clip = 'holster', duration = 200 },
        },
    },
}

-- per-weapon overrides for weapons that look wrong with group defaults
Config.WeaponOverrides = {
    -- [`WEAPON_RPG`] = { bone = 24818, offset = vec3(-0.25, -0.25, 0.1), rotation = vec3(0.0, 90.0, 0.0) },
}
