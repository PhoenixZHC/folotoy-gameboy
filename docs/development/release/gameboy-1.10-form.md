<p align="right"><a href="gameboy-1.10-form.zh_CN.md">简体中文</a> · <strong>English</strong></p>

# GameBoy 1.10 usage and update notes

## Use

1. The local full image includes fourteen games. Flash at `0x0` only for an intentional full installation; it replaces firmware, games, saves, settings and pairing. A compatible app-only update uses `0x10000` and leaves the other partitions intact.
2. Select Connect controller, enable pairing on the input device, select its name with board Up/Down and confirm with OK. If Xbox mode is not recognized, try a compatible BLE HID Android mode. ESP32-C3 does not support Bluetooth Classic or USB/2.4 GHz receivers.
3. After connection, select Game list and start with A or board OK. Release held confirmation before pressing again. The fourteen original games are preinstalled.
4. Controller directions/A/B/Select/Start retain their roles. Keyboard W/A/S/D maps to directions, J/K to A/B and I/L to Select/Start. Xiaomi RC001 uses the existing horizontal mapping. See [controller details](../controller-test.md); the tested remote's single-key limitation remains.
5. Hold board OK or Select for about one second to pause. Pause's sixth item cycles portrait, landscape and flipped landscape for the current game. Resume applies it. Menus and the launch animation remain portrait. Hold the device counterclockwise for landscape and clockwise for flipped landscape.
6. Settings adjusts volume, brightness and sound; its fourth item saves the default orientation for future games. This does not change the current session. The version displayed by Settings comes from the compiled application and is now 1.10.
7. Save inside the game before synchronizing battery RAM or exiting. Saves are cartridge RAM, not arbitrary save states. Screen off pauses the game until a fresh wake press is released.
8. Game management opens the password-free FoloToy-GB hotspot; visit `http://192.168.4.1` to upload compatible ROMs, rename or delete games. Leaving the page stops the hotspot. At most sixteen games fit, subject to available space.

## Update

- Incremented the software version from 1.9 to 1.10 at the user's request.
- Retains three game orientations, saved default and current-game switching, and the CCC initialization fix for compatible BLE Android-mode controllers.
- Retains the same fourteen ROMs, partition layout and functional source as the user-tested 1.9 orientation build. Only the version definition and documentation change; new BIN/ELF hashes identify 1.10.

## Validation boundary

The orientation build labeled 1.9 passed the user's tests on COM13. Version 1.10 is a new build and package, not a new on-device acceptance. Until a separately approved flash, COM13 remains on the tested 1.9 build. Existing controller/game and endurance limits remain. Current artifact identities and checks are in the [firmware guide](gameboy-firmware.md) and [validation record](../gameboy-validation.md). No tag or public firmware Release is created.
