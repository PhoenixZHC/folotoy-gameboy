<p align="right"><a href="gameboy-orientation-delivery.zh_CN.md">简体中文</a> · <strong>English</strong></p>

# Game Boy orientation update: accepted fourteen-game delivery

Historical accepted build: this page binds the 1.9 orientation image installed on COM13. The source/package version was subsequently incremented to 1.10 without changing functional source or games; see [1.10 usage](gameboy-1.10-form.md) and [current firmware](gameboy-firmware.md). Version 1.10 has not been flashed or newly accepted on device.

On 2026-10-19 the user reported that testing passed after COM13 was fully
installed with the orientation/Android-mode update and fourteen preinstalled
games. This accepts the exercised iteration. No itemized test matrix, controller
model/firmware, all-game playthrough or endurance result was supplied.

## Complete local package

Archive directory: `artifacts/releases/GameBoy-1.9-orientation-14games/`.
Full image: `FoloToy-GameBoy-orientation-14games-full.bin`, 8,388,608 bytes.
Flash at `0x0` for an intentional complete installation; this replaces firmware,
games, saves, settings and pairing keys. The fourteen original games are included.
The earlier clean image has no games and is not this delivery. Prior packages
are retained. The version label remains 1.9, so use the following hashes to
identify this update; the October 14 package does not contain it.

| Artifact | SHA-256 |
| --- | --- |
| Full fourteen-game BIN | `3adbf6c3145da2c5d46d285567dae8e6d675e2d5048f599b0144766832a300f7` |
| Application | `172cb244dfe43d83a6d80acaf7339f41fb44831066bf7d156c6eda6fa7eae5fd` |
| Matching ELF | `06da8b194bf6f17d8ad62c9ea494832068e21369f8f0986bc71223441568d1be` |

The directory retains the full image/checksum, app, ELF/MAP, merged firmware,
bootloader, partition table, saves image, flash arguments and `manifest.json`.
Ten copied files, application/ELF identity, component/layout consistency and
all fourteen ROM names/hashes were checked; the ROM partition is unchanged
from the archived fourteen-game 1.9 package. No rebuild or additional flash was
performed during this archival step.

## Use

- Pause's sixth item cycles the current game through portrait, landscape and
  flipped landscape. Resume applies the selection. Menus remain portrait.
- Settings' fourth item cycles and saves the default for future games. It does
  not change the current game. No saved value means portrait.
- Landscape: hold the device counterclockwise; flipped landscape: clockwise.
  Inputs retain their game directions. Hold board OK or Select for Pause.
- If Xbox mode is not recognized, try a compatible BLE HID Android mode.
  ESP32-C3 still does not support Bluetooth Classic or USB/2.4 GHz receivers.

Full instructions: [1.9 usage/update form](gameboy-1.9-form.md). Implementation
and compatibility: [game orientation](../gameboy-orientation.md).

## Validation and repository scope

Build: PASS, ESP-IDF 5.5.3; reuse of the exact tested application.
Host tests: PASS, 43 groups and 0 failures, with unchanged valid results reused.
Device tests: PASS for the full write/hash, 35-second matching startup identity
and the user's reported successful iteration tests; COM13 was released.
Unverified: exhaustive controller/firmware coverage, repeated reconnects,
all-game playthroughs, power-loss saves, endurance and instrumented performance.
The Bash gate wrapper was not run on Windows; native checks and actionlint were
used. See [validation](../gameboy-validation.md) for evidence and history.

Only source, tests and bilingual documentation are synchronized to the existing
Git repository. ROMs, full firmware, ELF/MAP, saves and raw logs remain local.
This does not create a tag, GitHub Release or community publication. Git history
records the resulting source commit; the local manifest binds the exact binaries.
