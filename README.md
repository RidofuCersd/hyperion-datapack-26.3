# Hyperion Sword Datapack & Optional Resource Pack (Minecraft 26.3)

A custom Minecraft Java Edition (**26.3**) datapack adding the **Hyperion** Netherite sword with the **Wither Impact** ability, alongside an **optional animated resource pack** hosted here for players who want custom animated sword visuals.

> **Standalone Datapack:** The datapack published on **Modrinth** and **CurseForge** works completely on its own without requiring any resource pack. Installing the resource pack from this repository is purely optional.

---

## Repository Structure

- `datapack/` — Main 26.3 Hyperion sword datapack (`pack.mcmeta` + `data/cmd/...`):
  - **Wither Impact (Right Click):** Teleports up to 10 blocks forward and implodes, dealing 96 base damage (64 to undead mobs) within a 10-block radius across 50 targetable mobs.
  - **Sword Enchantment Scaling:** Supports `Sharpness`, `Smite`, `Bane of Arthropods`, `Fire Aspect`, `Looting`, and `Telekinesis I` (`#minecraft:swords`).
  - **Wither Shield:** Restores 8 HP and grants Absorption III + Resistance III for 5 seconds (silent explosion/teleport SFX).
  - **Crafting Recipe:** Craft an unenchanted Hyperion by placing 2 Nether Stars vertically above 1 Stick in any column of a Crafting Table.
- `resourcepack/` — Source files for the **optional** 19-frame animated resource pack (`16x304`, `frametime: 2`) mapped via `custom_model_data: "hyperion"` so renaming on an Anvil preserves the custom texture.
- `releases/Hyperion_Datapack_26.3.zip` — Ready-to-use zipped datapack you can drop directly into `.minecraft/saves/<your_world>/datapacks/`.
- `releases/Hyperion_ResourcePack_26.3.zip` — Ready-to-use zipped resource pack you can drop directly into `.minecraft/resourcepacks/`.
- `src/` — Development history from the initial 26.3 `carrot_on_a_stick` prototype (`v1_carrot_on_a_stick`) to the 47-mob `netherite_sword` iteration (`v2_netherite_47_mobs`).

---

## Installation

### 1. Datapack (Required)
1. Download `releases/Hyperion_Datapack_26.3.zip` (or from **Modrinth** / **CurseForge**, or zip the contents of `datapack/`).
2. Place `Hyperion_Datapack_26.3.zip` into `.minecraft/saves/<your_world>/datapacks/`.
3. Run `/reload` in-game.

### 2. Animated Resource Pack (Optional)
1. Download `releases/Hyperion_ResourcePack_26.3.zip` (or zip the contents of `resourcepack/`).
2. Place `Hyperion_ResourcePack_26.3.zip` into `.minecraft/resourcepacks/`.
3. Enable it in **Options → Resource Packs** (vanilla Netherite swords remain unchanged).

---

## Commands

- Give enchanted Hyperion: `/function cmd:give`
- Initialize scoreboards & player immunity *(optional)*: `/function cmd:rightclick/hypesetup` — Scoreboards already auto-initialize on load via `minecraft:load`, and Wither Impact only damages the 50 mobs listed in `#cmd:hyperion_all`.
- Apply Telekinesis I to held sword: `/enchant @s cmd:telekinesis`

---

## License

See [LICENSE](LICENSE) for full license terms.

---

## Disclaimer & Credits

- The datapack code, functions, recipes, and item model JSON definitions in this repository are maintained for Minecraft Java Edition 26.3.
- The optional sprite texture (`resourcepack/assets/cmd/textures/item/hyperion.png`) is provided as an optional visual add-on; if you redistribute or fork the resource pack, please verify sprite rights or substitute your own artwork.
