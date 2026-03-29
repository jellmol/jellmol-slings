lib.callback.register('jellmol-slings:server:attachSling', function(source, weaponSlot, weaponGroup)
    weaponSlot = tonumber(weaponSlot)
    if not weaponSlot then return false end
    if type(weaponGroup) ~= 'number' then return false end

    local slot = exports.ox_inventory:GetSlot(source, weaponSlot)
    if not slot then return false end

    local itemData = exports.ox_inventory:Items(slot.name)
    if not itemData or not itemData.weapon then return false end

    local group = Config.WeaponGroups[weaponGroup]
    if not group or not group.requiresSling then return false end

    if slot.metadata and slot.metadata.sling then return false end

    local removed = exports.ox_inventory:RemoveItem(source, Config.SlingItem, 1)
    if not removed then return false end

    local metadata = slot.metadata or {}
    metadata.sling = true
    exports.ox_inventory:SetMetadata(source, weaponSlot, metadata)

    return true
end)

RegisterNetEvent('jellmol-slings:server:updateVisibleWeapons', function(weapons)
    local source = source
    if type(weapons) ~= 'table' then return end

    local sanitized = {}
    for i = 1, math.min(#weapons, 20) do
        local w = weapons[i]
        if type(w) == 'table' and type(w.hash) == 'number' then
            local comps = {}
            if type(w.components) == 'table' then
                for j = 1, math.min(#w.components, 20) do
                    if type(w.components[j]) == 'number' then
                        comps[#comps + 1] = w.components[j]
                    end
                end
            end

            sanitized[#sanitized + 1] = {
                hash = w.hash,
                tint = type(w.tint) == 'number' and w.tint or 0,
                components = comps,
            }
        end
    end

    Player(source).state:set('visibleWeapons', sanitized, true)
end)

AddEventHandler('playerDropped', function()
    local source = source
    Player(source).state:set('visibleWeapons', nil, true)
end)

print('[jellmol-slings] Started')
