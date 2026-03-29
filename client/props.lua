SlingProps = {}

local myProps = {}
local otherProps = {}

function SlingProps.Create(ped, weaponHash, tint, components)
    local group = Config.WeaponGroups[GetWeapontypeGroup(weaponHash)]
    if not group then return nil end

    local override = Config.WeaponOverrides[weaponHash]
    local bone = override and override.bone or group.bone
    local offset = override and override.offset or group.offset
    local rotation = override and override.rotation or group.rotation

    lib.requestWeaponAsset(weaponHash, 5000, 31, 0)

    local prop = CreateWeaponObject(weaponHash, 0, 0.0, 0.0, 0.0, true, 1.0, 0, false, true)
    if not prop or prop == 0 then return nil end

    local boneIndex = GetPedBoneIndex(ped, bone)
    AttachEntityToEntity(prop, ped, boneIndex,
        offset.x, offset.y, offset.z,
        rotation.x, rotation.y, rotation.z,
        true, true, false, false, 2, true
    )

    if tint and tint > 0 then
        SetWeaponObjectTintIndex(prop, tint)
    end

    if components then
        for i = 1, #components do
            pcall(GiveWeaponComponentToWeaponObject, prop, components[i])
        end
    end

    RemoveWeaponAsset(weaponHash)
    return prop
end

function SlingProps.Delete(prop)
    if not prop or not DoesEntityExist(prop) then return end
    DetachEntity(prop, false, true)
    DeleteEntity(prop)
end

function SlingProps.GetMyProp(hash)
    return myProps[hash]
end

function SlingProps.SetMyProp(hash, handle)
    myProps[hash] = handle
end

function SlingProps.RemoveMyProp(hash)
    myProps[hash] = nil
end

function SlingProps.DeleteAllMyProps()
    for hash, prop in pairs(myProps) do
        SlingProps.Delete(prop)
    end
    myProps = {}
end

function SlingProps.SetOtherProp(serverId, hash, handle)
    if not otherProps[serverId] then
        otherProps[serverId] = {}
    end
    otherProps[serverId][hash] = handle
end

function SlingProps.DeleteAllOtherProps(serverId)
    if serverId then
        local props = otherProps[serverId]
        if props then
            for _, prop in pairs(props) do
                SlingProps.Delete(prop)
            end
        end
        otherProps[serverId] = nil
    else
        for id, props in pairs(otherProps) do
            for _, prop in pairs(props) do
                SlingProps.Delete(prop)
            end
        end
        otherProps = {}
    end
end

function SlingProps.DeleteAll()
    SlingProps.DeleteAllMyProps()
    SlingProps.DeleteAllOtherProps()
end

AddEventHandler('onClientResourceStop', function(resource)
    if resource ~= cache.resource then return end
    SlingProps.DeleteAll()
end)
