<p align="right"><a href="gameboy-orientation.zh_CN.md">简体中文</a> · <strong>English</strong></p>

# Game orientation and Android-mode controllers

Version follow-up: the source/package version is now 1.10; see [1.10 instructions](release/gameboy-1.10-form.md) and [current firmware](release/gameboy-firmware.md). The implementation and fourteen games are unchanged. The 1.9 label and acceptance below describe the tested predecessor; COM13 has not been updated to 1.10.

The user reported this iteration passed testing on 2026-10-19 after the fourteen-game full installation on COM13. The complete local archive and acceptance limits are recorded in [accepted delivery](release/gameboy-orientation-delivery.md). No itemized controller/firmware or endurance matrix was supplied.

This development update ports the applicable changes from local FC commit
`424c52445b7a460dca6b6d834a5d91b43d89e779` to Game Boy. The existing version
label remains 1.9; historical 1.9 images do not contain this update. Artifact
hashes distinguish the new build. The FC checkout is unchanged.

## Controls

Only game pixels rotate. Home, pairing, game lists, Settings, Pause, error
pages and the launch animation remain portrait. Settings has a fourth item
that cycles the default game orientation: portrait, landscape, flipped
landscape. The fifth item returns. The default is stored in
`gb_settings/landscape`: 0, 1 or 2. Missing or invalid values leave the startup
default at portrait. A failed save restores the previous default and shows an
error. Existing volume, brightness, sound and pairing data keep their keys.

Pause retains its five actions and adds a sixth to cycle the current game's
orientation. Resume applies it without restarting the game or changing the
saved default. A new game uses the saved default. Changing the default from
Pause's Settings does not rotate the current session. Inputs retain game
directions in every orientation.

Portrait keeps the centered 240 by 216 image. Landscape rotates clockwise
into 240 by 266 physical pixels, centered at (0,27); hold the device
counterclockwise. Flipped landscape rotates the other way; hold the device
clockwise. The 160 by 144 source is retained in full, with nearest-neighbor
scaling and less than one output pixel of aspect-ratio rounding. Black margins
surround horizontal games and the portrait bottom hint is omitted. Both
monochrome and existing color rendering paths use the same coordinate mapping;
this does not enable additional CGB cartridges.

The display drains pending work before orientation changes, invalidates its
previous-frame cache and clears on resume. Rotation uses the existing DMA
strips with no extra full-frame buffer or panel-register changes. Portrait
keeps dirty-strip skipping; landscape skips identical whole frames and sends
all strips for a changed frame. No instrumented landscape performance measurements were supplied.

## Android-mode controllers

Use a controller's Bluetooth LE HID Android mode if its Xbox mode is not
recognized. The migrated BTstack fix preserves a scheduled CCC notification
subscription when its descriptor arrives before the end of a discovery page.
If the search ends without CCC it reports an error instead of leaving the
request waiting. This fixes initialization; it does not add a name-based
compatibility bypass or alter mapping, encryption or timeout policy.

FC's user reported Q36 D mode and IINE pocket mini/Pro Android and Xbox modes
working with the source fix. Those are FC results, not acceptance of this
Game Boy build. Android mode must actually use BLE HID: ESP32-C3 cannot use
Bluetooth Classic, USB or a 2.4 GHz receiver. Controller model, firmware,
reconnection and simultaneous buttons require individual testing.

## Validation

Host checks cover every source pixel in three orientations at native/enlarged
sizes, monochrome/color row output, buffer guards, LCD strip boundaries,
unchanged frames, display-drain errors, settings/pause/resume/default isolation,
save failure, and five production CCC response scenarios. Both native host
runner and the shared validation entry point include the new tests. See the
[validation record](gameboy-validation.md) for the actual run and pending device
checks. No flash, commit, push or publication is implied by this update.
