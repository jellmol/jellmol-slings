# jellmol-slings

Visible weapon carry for FiveM. Weapons show on the player's body when holstered, synced to other players via state bags (no networked entities). Attach a sling to rifles/shotguns for quickdraw.

## Dependencies

- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_inventory](https://github.com/overextended/ox_inventory)

## Setup

1. Drop into your resources folder and `ensure jellmol-slings` after ox_lib and ox_inventory
2. Set `setr inventory:weaponanims 0` in your ox config -- this resource handles weapon animations instead
3. Add the sling item to `ox_inventory/data/items.lua`:

```lua
['gun_sling'] = {
    label = 'Weapon Sling',
    weight = 200,
    consume = 0,
    client = { export = 'jellmol-slings.useSling' },
},
```

4. Tweak weapon groups and bone offsets in `config/config.lua`

## Usage

Weapon groups are detected via `GetWeapontypeGroup` -- no per-weapon config needed.

- Pistols and melee are always visible on body when holstered
- Rifles, shotguns, SMGs, etc. need a sling attached first
- Equipping a weapon with a sling uses a faster draw animation (quickdraw)
- Use the sling item while holding a weapon to attach it permanently

## License

See [LICENSE](LICENSE).
