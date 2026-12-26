![VaultBreach — C4 Bank Vault Mod for GTA VI](thumbnail.jpg)

# VaultBreach (GTA VI / VODKA)

A standalone **C++ ASI mod** for **GTA VI (VODKA + ViceHook)** that lets you breach Leonida's bank vault doors using **Sticky Bombs (C4)** — completely independent, with zero dependency on Kerosene or any other mod menu.

---

## Features

- **100% Standalone:** Only depends on `ViceHook.dll` (no Kerosene or VISE required).
- **All 4 Leonida Bank Vault Door Models Supported:** Automatically detects `0x88F8E77793317CE0`, `0xEE9320A659DC5F42`, `0x6019027016986FC1`, and `0xAC811E2FB2108556`.
- **Sticky Bomb (C4) Breaching** *(configurable)*:
  - Blow open bank vault doors with **1 Sticky Bomb (C4)** by default (configurable from `1` to `5` in `VaultBreach.ini`, supporting both simultaneous and sequential blasts).
- **Native GTA VI Door System & Interior Preloading:**
  - Pins the vault interior before breaching (`PIN_INTERIOR`) and swings the door open through the game's own door system up to **90°** (with automatic rotation fallback).
- **Wanted Level:** Grants **3 wanted stars** on breach by default (configurable in `VaultBreach.ini`).
- **Smart Vault Cart Loot (Marked Bills):**
  - Inspects the bank vault cash cart (`0x084638FBEBC5B0B0`) after the door swings open.
  - **If native game cash is already on the cart** (e.g., during a Yasmani armored truck event), **nothing extra is spawned**.
  - **If the cart is empty**, spawns **2 to 3 random full 5-bundle stacks** of native Marked Bills (`0x96CBFC2474941578`, `$1,800 × 5 = $9,000` per `F` pickup, **$18,000 – $27,000** total in just **2–3 `F` pickups**), aligned cleanly in a single row and fully lootable with the game's native **`F`** prompt.
- **Clean Hot-Reload (`Insert`):**
  - Reloading plugins automatically closes previously breached vault doors and cleans up any remaining spawned bill stacks.

---

## Requirements

- **GTA VI** running via **VODKA**
- **ViceHook** (`ViceHook.dll` installed in VODKA's `mods` folder)

---

## Installation

### Automatic (Recommended)

1. Extract this package.
2. Double-click **`Install.bat`**.
3. Enter your VODKA folder path (e.g., `C:\Users\YourName\AppData\Local\VODKA`) — or press **`Enter`** to accept the auto-detected default path.
4. `VaultBreach.asi` and `VaultBreach.ini` will be installed into `<VODKA>\mods\`.

### Manual

Copy both files from the `files\` folder into your VODKA `mods` folder (default: `%LOCALAPPDATA%\VODKA\mods\`):

- `files\VaultBreach.asi` → `<VODKA>\mods\VaultBreach.asi`
- `files\VaultBreach.ini` → `<VODKA>\mods\VaultBreach.ini`

### Uninstall

Run **`Uninstall.bat`** and enter your VODKA folder path, or manually delete `VaultBreach.asi` and `VaultBreach.ini` from `<VODKA>\mods\`.

---

## How to Use

1. Walk up to any bank vault door.
2. Plant a **Sticky Bomb (C4)** on the door and detonate.
3. The vault door swings open and you receive **3 wanted stars**.
4. Loot the **Marked Bills** from the cash cart with **`F`** (a single duffel bag holds 20 individual bundles = 4 full 5-stacks = `$36,000`).
5. Press **`Insert`** to hot-reload `VaultBreach.ini` changes in-game; previously opened vault doors will close automatically.

---

## Configuration (`VaultBreach.ini`)

### `[VaultBreach]`

| Option | Default | Description |
|---|---|---|
| `VaultDoorHashes` | `0x88F8...,0xEE93...,0x6019...,0xAC81...` | 64-bit model hashes of the bank vault doors |
| `VaultCartHashes` | `0x084638FBEBC5B0B0` | 64-bit model hash of the vault cash cart |
| `RequireStickyBomb` | `1` | `1` = Sticky Bombs only, `0` = any explosion |
| `RequiredStickyBombs` | `1` | Number of Sticky Bombs required to breach (`1`–`5`) |
| `TriggerRadius` | `3.2` | Detection radius around the vault door (meters) |
| `DoorOpenAngle` | `90.0` | Maximum door opening angle in degrees (max `90.0`) |
| `AutoSwingDirection` | `1` | Automatically choose swing direction based on hinge side |
| `UseDoorSystem` | `1` | Open vault doors via GTA VI's native door system |
| `PinVaultInterior` | `1` | Preload/pin the vault interior before opening |
| `ResetRobberySiteOnBreach` | `0` | Reset bank robbery site on breach (`0` recommended) |
| `WantedLevel` | `3` | Wanted level applied when the vault breaches (`0`–`6`) |
| `CooldownSeconds` | `900` | Per-vault cooldown in seconds (15 minutes) |

### `[Loot]`

| Option | Default | Description |
|---|---|---|
| `EnableCustomLoot` | `1` | `1` = spawn full 5-bundle stacks on empty carts, `0` = off |
| `MinFullBundles` | `2` | Minimum number of full 5-stacks (`2` = `$18,000`, 2× `F`) |
| `MaxFullBundles` | `3` | Maximum number of full 5-stacks (`3` = `$27,000`, 3× `F`) |
| `BillModel` | `0x96CBFC2474941578` | Native bill prop hash (`$1,800` each → `$9,000` per 5-stack) |
| `BillValue` | `1800` | Dollar value per individual bundle (used for logs/notifications) |
| `CartSearchRadius` | `14.0` | Search radius for the vault cash cart (meters) |
| `CartTopZOffset` | `-0.044` | Vertical placement offset relative to cart top tray (meters) |
| `ExistingBillsModels` | `0x96CB...,0xCD61...,0xBD2A...,0xBDC9...` | Model hashes checked to avoid spawning duplicate cash |

---

## Verified Marked Bills Hashes (GTA VI 1.0.2.1)

| World Prop Hash | Inventory Item Hash | Value / Bundle | Full 5-Stack (1× `F`) |
|---|---|---|---|
| `0x96CBFC2474941578` | `0x38AA25DF` (`Marked Bills #3`) | $1,800 | **$9,000** |
| `0xCD618C56171950A2` | `0x0E75D177` (`Marked Bills #1`) | $900 | **$4,500** |
| `0xBD2A16E130122F21` | `0x4D394EFD` (`Marked Bills #4`) | $360 | **$1,800** |
| `0xBDC9610CA967B2BB` | `0x0E75D177` (thick prop) | $900 | — |

---

## Notes

- Intended for **offline single-player** only.
- Runtime diagnostics are logged to `ViceHook.log` under the `[VaultBreach]` prefix.

---

## Author & Sharing

- **Author:** **Integer**
- **Redistribution / Sharing:** If you share, showcase, or redistribute this mod anywhere, you **must credit Integer as the author** and **include a link/reference back to the original repository**.
