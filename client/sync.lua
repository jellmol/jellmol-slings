AddStateBagChangeHandler('visibleWeapons', nil, function(bagName, key, value, reserved, replicated)
    local ply = GetPlayerFromStateBagName(bagName)
    if ply == 0 then return end

    local serverId = GetPlayerServerId(ply)
    if serverId == cache.serverId then return end

    SlingProps.DeleteAllOtherProps(serverId)

    if not value or #value == 0 then return end

    local ped = GetPlayerPed(ply)
    if not DoesEntityExist(ped) then return end

    for i = 1, #value do
        local weaponData = value[i]
        if type(weaponData) == 'table' and type(weaponData.hash) == 'number' then
            local prop = SlingProps.Create(ped, weaponData.hash, weaponData.tint, weaponData.components)
            if prop then
                SlingProps.SetOtherProp(serverId, weaponData.hash, prop)
            end
        end
    end
end)

RegisterNetEvent('onPlayerDropped', function(serverId)
    SlingProps.DeleteAllOtherProps(serverId)
end)
