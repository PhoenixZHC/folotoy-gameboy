<p align="right"><a href="gameboy-firmware.zh_CN.md">简体中文</a> · <strong>English</strong></p>

# Game Boy firmware image and GitHub handoff

## Current version 1.10 package (2026-10-19)

At the user's request, `PROJECT_VER` is incremented from 1.9 to 1.10. Functional source, partition layout and fourteen games are unchanged from the accepted orientation build. The new complete image is `artifacts/releases/GameBoy-1.10-14games/FoloToy-GameBoy-1.10-14games-full.bin`, 8,388,608 bytes. Full SHA-256: `423d6f6dd76484c269bab3d1ff1d175d9f1de86bb512847a13147d24aa9b9ead`; app SHA-256: `0132e2be822209c9a55a3ef6809ff8c4c985363662b581e12fa24da3619f243d`; matching ELF SHA-256: `9c09b48fd583d95821cc903fc4f23d9c64b9cf639777201d108f89f4d80b8bc3`.

ESP-IDF 5.5.3 build, embedded version 1.10, ELF identity, merged/clean/full images, partition bounds, ten archived file hashes and the unchanged fourteen-game ROM partition were verified. The adjacent manifest/checksum retain the exact identity and matching app/ELF/MAP/bootloader/table/saves/flash arguments. Related packaging/layout checks passed (17 tests); the 43 host groups retain valid functional results. Version 1.10 Device tests: NOT RUN. COM13 still runs the user-tested 1.9 orientation build; no additional flash was performed. Old packages remain. Full installation at 0x0 replaces all data; a compatible app-only update is at 0x10000 after separate flash approval. See [1.10 instructions](gameboy-1.10-form.md).

Latest accepted local delivery (2026-10-19): [orientation update with fourteen games](gameboy-orientation-delivery.md). The complete 8 MiB BIN and ten matching files are archived in `artifacts/releases/GameBoy-1.9-orientation-14games/`. COM13 runs the same image; the user reported this iteration passed testing. Full SHA-256: `3adbf6c3145da2c5d46d285567dae8e6d675e2d5048f599b0144766832a300f7`. No new rebuild or flash was performed for archival. The pending acceptance statements below describe the earlier handoff.

## Orientation update with fourteen games (2026-10-19)

COM13 now runs the orientation/Android-mode update with the original fourteen preinstalled games. The locally retained image is `build/fc-sync-validation/FoloToy-GameBoy-orientation-14games-full.bin`, 8 MiB, SHA-256 `3adbf6c3145da2c5d46d285567dae8e6d675e2d5048f599b0144766832a300f7`; its adjacent manifest/checksum bind the current app/ELF and game identities. Application and ELF are unchanged from the validated development build. All fourteen games and the complete ROM partition match the historical 1.9 package. The full write replaced data; write hash and 35-second startup identity passed, and COM13 was released. Visual/controller/game acceptance is pending. This corrects the earlier empty clean installation; see [validation](../gameboy-validation.md). The version label remains 1.9, so identify the build by its hash. The 2026-10-14 package below is historical and lacks the orientation/CCC update.


## Current 1.9 fourteen-game image (2026-10-14)

`artifacts/releases/FoloToy-GameBoy-1.9-14games-full.bin` is the locally archived, approved image installed on COM14 at `0x0`: 8,388,608 bytes, SHA-256 `7619395c66001712431000fa45cf9738b3b37805db4bf82c78a213370a76d47c`. All fourteen ROM names and SHA-256 values match the historical 1.8 manifest. Application: `build/xiaomi-validation/FoloToy-AI-Passport.bin`, 2,532,848 bytes, SHA-256 `af0da2418cb4bdfc4142ee84b9927fe935c773b7544fafe24d1241a7e01fe7f1`; matching ELF SHA-256 `c954b0bd6b2e18c6c07e50191e6909498a618e4ec2cbfad4c6ad5a48708cc736`. The adjacent manifest/checksum retain this identity. Clean image: `artifacts/releases/FoloToy-GameBoy-1.9-8MB-clean.bin`, SHA-256 `b459d74dce98bd4bfa4c67ae62da5b33dcd26be7635f1825f66533c85c3fd6a7`.

The full write replaced FC 1.5, games, saves, settings and bonds. Write hash, startup version and ELF matched; user-confirmed remote/menu behavior passed. Build and 40 host groups passed; native Windows checks were used rather than the complete Bash wrapper. Reconnect, endurance, all-game compatibility and power-loss saves remain unverified. Raw logs and ROM-bearing images remain local, outside Git and public Release assets. See [validation](../gameboy-validation.md) and [1.9 usage/update form](gameboy-1.9-form.md). Historical images below are preserved.

## 1.8 fourteen-game full-image flash (2026-10-12)

At the user's request, `artifacts/releases/FoloToy-GameBoy-1.8-14games-full.bin` was written to COM14 at `0x0`, replacing the previous FC games, saves, settings, and pairing data. The image is 8,388,608 bytes and includes the original fourteen GB games; all source ROM SHA-256 values match the 1.7 manifest. Full-image SHA-256: `b7aeab13ae5215b286d714c42a942b88ac3af01bacf45d13bc87165ef5b99b82`; application SHA-256: `cd567b0217eb9f01cdd7789b9c2283afe6cd6d3fe8bc0dccbcbc5d73ee79d519`. The adjacent manifest records application, ELF, and game identities.

The ESP-IDF 5.5.3 incremental build, full-image generation and verification, and flash write hash check passed. A 30-second serial observation showed BLE discovery activity without panic/watchdog markers, but complete startup identity lines were not captured. The user subsequently reported no issues during testing; no per-game playthrough, controller firmware or endurance checklist was supplied, so acceptance is not expanded beyond that feedback. Pre-commit verification: 38 host groups passed, 0 failed (32 focused and 6 supplementary); actionlint passed. The unchanged ESP-IDF 5.5.3 application verified in this session was reused; the fourteen source ROMs, full image and component consistency were rechecked. The complete Bash gate is unavailable on this host; native checks are not reported as a successful run of that entry point. Statements below that 1.8 was not flashed describe the earlier state.

## Global Select return (2026-10-12)

Every existing long-OK back/exit action also accepts a one-second Select hold: Settings (finish editing first), Controller test, Game management, game/empty lists, and Pause (exit after a successful save). Pairing cancel/retry uses the same event, but board buttons remain necessary when no controller input is available before connection/confirmation. Entry and return from child pages require release before another hold, preventing cascading exits. In Controller test, a short Select press is displayed; a one-second hold returns. The GameBoy 1.8 fourteen-game full image was flashed to COM14 on 2026-10-12; the user subsequently reported no issues during testing. Acceptance is limited to the exercised behavior, not all games, controllers or long-term stability.


## 2026-10-12 controller update

The GameBoy 1.8 fourteen-game full image was flashed to COM14 on 2026-10-12; the user subsequently reported no issues during testing. Acceptance is limited to the exercised behavior, not all games, controllers or long-term stability.

This product uses the five partitions in the repository-root `partitions.csv`, not the three-partition upstream template. The clean release image is **8,388,608 bytes (8 MiB)**. It is assembled from the ESP32-C3 bootloader at `0x0`, partition table at `0x8000`, application at `0x10000`, and a reproducibly generated initial SPIFFS image at `0x710000`. Every other byte is `0xFF`. In particular, NVS (`0x9000`–`0xEFFF`), PHY (`0xF000`–`0xFFFF`) and the entire ROM region (`0x310000`–`0x70FFFF`) contain no settings, controller bonds or games. The initialized saves filesystem contains only the public `assets/initial_saves/README.txt`, no game progress.

## 1.7 cumulative update notes (2026-10-10)

- Expanded the local preinstalled selection from two games to fourteen: Super Mario Land, Kirby, Pokemon Red, Contra, Castlevania, Ninja Gaiden, Battletoads, Dragon Ball Z, Gradius, Super Robot Wars, Doraemon Racing, Alien Battle, Battle City, and Hammerin' Harry. See the [classic selection](../gameboy-classics-1.5.md) for exact ROM identities and hashes.
- Added standard BLE HID parsing for common 8/12-button and Android layouts, preserved held inputs across report IDs, supported left-stick directions, retained real BLE descriptors, expanded advertisement recognition, and improved failed-connection and stale-bond recovery.
- Improved ordered multi-button buffering to reduce missed short A/B presses while holding a direction. Pause, exit and disconnect clear queued inputs; game entry and resume require release.
- Moved the compact CPU interpreter and common read path into instruction RAM, reduced redundant background/sprite and window-covered rendering work, and adjusted display updates according to workload.
- Device testing confirmed substantially smoother motion and audio in Kirby and Gradius: 59.6–59.8 emulated fps and 14.9–29.8 display updates per second in this observation. Performance varies; constant full frame rate and complete game/controller compatibility are not guaranteed.

Preinstalled games are included only in the local fourteen-game full image; application-only updates do not add games. Full installation at 0x0 replaces existing data; compatible application updates write only 0x10000. GitHub contains source, tests and documentation, not ROMs, preloaded firmware or device logs.

## Build and verify

Activate ESP-IDF 5.5.3 and build for `esp32c3`. The upstream complete gate runs `./tools/validate.sh`; its firmware mode also produces `build/FoloToy-GameBoy-8MB-clean.bin` and a `.sha256` sidecar. On Windows, after `idf.py build`, generate the same image with:

```powershell
& 'C:\Users\User\.espressif\python_env\idf5.5_py3.13_env\Scripts\python.exe' tools/package_gameboy_release.py
& 'C:\Users\User\.espressif\python_env\idf5.5_py3.13_env\Scripts\python.exe' tools/package_gameboy_release.py --verify
Get-FileHash -Algorithm SHA256 -LiteralPath 'artifacts\releases\FoloToy-GameBoy-8MB-clean.bin'
```

The packaging tool checks the fixed partition layout, source images, a freshly regenerated clean SPIFFS image, exact 8 MiB length, and erased unused/ROM/NVS bytes before writing the file. The local output is `artifacts/releases/FoloToy-GameBoy-8MB-clean.bin`; compare its SHA-256 with the adjacent `.sha256` file. Both local outputs are ignored by Git. Do not add commercial or user-supplied ROMs, device Flash readbacks, NVS dumps, saves, or pairing data to source control or a GitHub Release. The smaller `FoloToy-AI-Passport-full.bin` is an ESP-IDF merged firmware image that stops after the application; it is **not** an 8 MiB Flash image.

## Optional preinstalled games

The historical 1.7 classic image is `artifacts/releases/FoloToy-GameBoy-1.7-14games-full.bin`, using the production application in `build/release-1.7` (`GB_SIM_TEST=OFF`). The [1.5 selection and capacity](../gameboy-classics-1.5.md) remain applicable; the ROM partition is byte-identical. `FoloToy-GameBoy-1.7-app.bin` supports application-only updates at `0x10000` with the compatible layout. 1.7 application-only write/startup checks pass, and the user confirms substantially improved motion and sound. Old packages remain; commands below are a historical two-game example.

Pass repeatable `--rom` arguments to include local games in the normal writable ROM partition. If a source filename is too long, give one `--rom-name` per ROM in the same order (at most 31 UTF-8 bytes each). Source files are read without renaming or modifying them. Without `--output`, this mode writes `artifacts/releases/FoloToy-GameBoy-8MB-preloaded.bin`; omitting `--rom` still produces the empty clean image used by CI.

```powershell
$redRom = 'E:\ROMs\PokemonRed.gb'
$marioRom = 'E:\ROMs\SuperMarioLand.gb'
$packageArgs = @('tools/package_gameboy_release.py', '--build-dir', 'build/release-1.5', '--rom', $redRom, '--rom-name', 'Pokemon Red', '--rom', $marioRom, '--rom-name', 'Super Mario Land', '--output', 'artifacts/releases/FoloToy-GameBoy-1.5-full.bin')
& python.exe @packageArgs
& python.exe @packageArgs --verify
```

Replace the example paths and names with your local files; the Chinese companion contains the exact command and localized names used for this image. The two checked source files are 1,048,576 and 131,072 bytes respectively; the Mario filename's size suffix does not match its actual length, so validation uses its header and bytes. The preloaded image remains exactly 8 MiB, with empty NVS, PHY and initial saves. The packager verifies both ROM hashes and keeps the last two ROM directory sectors erased and writable. The games appear in the normal list, consume normal capacity, and can be renamed or deleted through Game management. Deletion persists through restart, and freed space can be reused by uploads; there is no boot-time restoration or second embedded copy. Only reinstalling the entire preloaded image restores the factory games.

This is a local first-install image. The command creates files but does not flash or publish anything. `--verify` requires the same ROM inputs and names and checks the complete image and checksum sidecar. A preloaded image fails clean-image verification when the ROM arguments are omitted. Keep the supplied ROMs and their generated image outside source control and the automatic public release flow.

## Installing and updating

**Only for first installation or an intentional full reset:** write the clean image from Flash offset `0x0`, for example with ESP-IDF's esptool after selecting the actual serial port:

```powershell
& python.exe -m esptool --chip esp32c3 -p COM14 -b 460800 write_flash --flash_mode dio --flash_freq 80m --flash_size 8MB 0x0 'artifacts\releases\FoloToy-GameBoy-8MB-clean.bin'
```

This overwrites the full 8 MiB, including all installed games, battery saves, settings and controller pairing keys. The clean image boots with an empty game list; use Game management and its `FoloToy-GB` Wi-Fi page to upload ROMs you may legally use. For an existing installation, update **only the application partition** at `0x10000` with `build/FoloToy-AI-Passport.bin` and keep the current compatible partition table, ROM, saves and NVS. Do not flash the clean image as an update.

The preloaded variant is also written from `0x0` on first installation and also overwrites all games, saves, settings and bonds. It starts with the selected games in the list. It is not an application-only update: flashing only `FoloToy-AI-Passport.bin` does not install these games. Obtain separate approval before using either full image on an existing device.

## Repository and release

Commit the source, paired English/Chinese documentation, tests, scripts, configuration and third-party license records. Keep `build/`, `artifacts/releases/`, `artifacts/baselines/`, `sdkconfig`, `managed_components/`, Python caches, ROMs, readbacks and user data out of Git. The tag workflow builds the clean image from committed source and attaches the `.bin` and checksum to the GitHub Release. A successful build and image-layout check do not prove a fresh-device boot; device acceptance and remaining performance limits are recorded in [baseline acceptance](../gameboy-acceptance.md).
