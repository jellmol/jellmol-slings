local equippedHash = nil
local hadSling = false

local function disableFiringFor(duration)
    local endTime = GetGameTimer() + duration
    CreateThread(function()
        while GetGameTimer() < endTime do
            DisablePlayerFiring(cache.playerId, true)
            Wait(0)
        end
    end)
end

local function getCompHashes(components)
    local hashes = {}
    if not components then return hashes end

    for i = 1, #components do
        local compData = exports.ox_inventory:Items(components[i])
        if compData and compData.client and compData.client.component then
            for _, hash in ipairs(compData.client.component) do
                hashes[#hashes + 1] = hash
            end
        end
    end

    return hashes
end

local function updateStateBag(weapons)
    TriggerServerEvent('jellmol-slings:server:updateVisibleWeapons', weapons)
end

local function getVisibleWeaponData(excludeHash)
    local items = exports.ox_inventory:GetPlayerItems()
    if not items then return {} end

    local visibleWeapons = {}

    for _, item in pairs(items) do
        if item.name and item.name:find('^WEAPON_') then
            local weaponHash = joaat(item.name)

            if weaponHash ~= excludeHash then
                local group = Config.WeaponGroups[GetWeapontypeGroup(weaponHash)]
                if group then
                    local shouldShow = not group.requiresSling
                        or (item.metadata and item.metadata.sling)

                    if shouldShow then
                        local tint = item.metadata and item.metadata.tint or 0
                        local comps = getCompHashes(item.metadata and item.metadata.components)

                        visibleWeapons[#visibleWeapons + 1] = {
                            hash = weaponHash,
                            tint = tint,
                            components = comps,
                        }
                    end
                end
            end
        end
    end

    return visibleWeapons
end

local function rebuildOwnProps()
    SlingProps.DeleteAllMyProps()

    local visibleWeapons = getVisibleWeaponData()

    for i = 1, #visibleWeapons do
        local w = visibleWeapons[i]
        local prop = SlingProps.Create(cache.ped, w.hash, w.tint, w.components)
        if prop then
            SlingProps.SetMyProp(w.hash, prop)
        end
    end

    updateStateBag(visibleWeapons)
end

AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
    if currentWeapon then
        local hash = currentWeapon.hash

        if hash == equippedHash then return end -- ammo update, not a real equip

        equippedHash = hash

        local prop = SlingProps.GetMyProp(hash)
        if prop then
            SlingProps.Delete(prop)
            SlingProps.RemoveMyProp(hash)
        end

        local group = Config.WeaponGroups[currentWeapon.group or GetWeapontypeGroup(hash)]
        if group then
            local hasSling = currentWeapon.metadata and currentWeapon.metadata.sling
            hadSling = hasSling or false
            local equip = hasSling and group.quickdrawAnim.equip or group.defaultAnim.equip

            CreateThread(function()
                lib.requestAnimDict(equip.dict)
                local coords = GetEntityCoords(cache.ped, true)
                TaskPlayAnimAdvanced(cache.ped, equip.dict, equip.clip,
                    coords.x, coords.y, coords.z, 0.0, 0.0, GetEntityHeading(cache.ped),
                    8.0, 3.0, equip.duration * 2, 50, 0.1
                )
                RemoveAnimDict(equip.dict)
            end)

            disableFiringFor(equip.duration)
        end

        updateStateBag(getVisibleWeaponData(hash))
    else
        local lastHash = equippedHash
        local lastHadSling = hadSling
        equippedHash = nil
        hadSling = false

        if lastHash then
            local lastGroup = Config.WeaponGroups[GetWeapontypeGroup(lastHash)]
            if lastGroup then
                local holster = lastHadSling and lastGroup.quickdrawAnim.holster or lastGroup.defaultAnim.holster
                CreateThread(function()
                    local anim = holster
                    lib.requestAnimDict(anim.dict)
                    local coords = GetEntityCoords(cache.ped, true)
                    TaskPlayAnimAdvanced(cache.ped, anim.dict, anim.clip,
                        coords.x, coords.y, coords.z, 0.0, 0.0, GetEntityHeading(cache.ped),
                        8.0, 3.0, anim.duration * 2, 50, 0.1
                    )
                    RemoveAnimDict(anim.dict)
                end)
            end
        end

        rebuildOwnProps()
    end
end)

exports('useSling', function(data, slot)
    local currentWeapon = exports.ox_inventory:getCurrentWeapon()
    if not currentWeapon then
        lib.notify({ type = 'error', description = 'You need a weapon equipped' })
        return
    end

    local group = Config.WeaponGroups[GetWeapontypeGroup(currentWeapon.hash)]
    if not group or not group.requiresSling then
        lib.notify({ type = 'error', description = 'This weapon doesn\'t support a sling' })
        return
    end

    if currentWeapon.metadata and currentWeapon.metadata.sling then
        lib.notify({ type = 'error', description = 'This weapon already has a sling' })
        return
    end

    local weaponGroup = GetWeapontypeGroup(currentWeapon.hash)
    local success = lib.callback.await('jellmol-slings:server:attachSling', false, currentWeapon.slot, weaponGroup)
    if success then
        lib.notify({ type = 'success', description = 'Sling attached' })
    end
end)

CreateThread(function()
    while not exports.ox_inventory:GetPlayerItems() do
        Wait(500)
    end

    local currentWeapon = exports.ox_inventory:getCurrentWeapon()
    if not currentWeapon then
        rebuildOwnProps()
    end
end)
