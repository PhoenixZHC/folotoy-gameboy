#!/usr/bin/env bash
set -euo pipefail

mode="${1:---all}"
repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

usage() {
    echo "Usage: $0 [--all|--static|--firmware]" >&2
}

run_static_checks() {
    local actionlint_bin
    local test_dir

    python3 tools/check_repo.py

    actionlint_bin="${ACTIONLINT_BIN:-}"
    if [[ -z "${actionlint_bin}" ]]; then
        actionlint_bin="$(command -v actionlint || true)"
    fi
    if [[ -z "${actionlint_bin}" || ! -x "${actionlint_bin}" ]]; then
        actionlint_bin="$(./tools/install-actionlint.sh)"
    fi
    "${actionlint_bin}" -color .github/workflows/*.yml

    test_dir="$(mktemp -d /tmp/ai-passport-host-tests.XXXXXX)"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gamepad_test.c main/gamepad_test.c -o "${test_dir}/test_gamepad_test"
    "${test_dir}/test_gamepad_test"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_ui_pixel_math.c main/ui_pixel_math.c \
        -o "${test_dir}/test_ui_pixel_math"
    "${test_dir}/test_ui_pixel_math"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_demo_navigation.c main/demo_navigation.c \
        -o "${test_dir}/test_demo_navigation"
    "${test_dir}/test_demo_navigation"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Icomponents/bsp/src \
        tests/test_bsp_display_rounding.c components/bsp/src/bsp_display_rounding.c \
        -o "${test_dir}/test_bsp_display_rounding"
    "${test_dir}/test_bsp_display_rounding"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Icomponents/bsp/src \
        tests/test_bsp_es8311_sleep_check.c components/bsp/src/bsp_es8311_sleep_check.c \
        -o "${test_dir}/test_bsp_es8311_sleep_check"
    "${test_dir}/test_bsp_es8311_sleep_check"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gamepad_discovery.c main/gamepad_discovery.c \
        -o "${test_dir}/test_gamepad_discovery"
    "${test_dir}/test_gamepad_discovery"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain -Icomponents/bluepad32/include \
        tests/test_bt_le_advertisement.c components/bluepad32/bt/uni_bt_le_advertisement.c \
        main/gamepad_discovery.c -o "${test_dir}/test_bt_le_advertisement"
    "${test_dir}/test_bt_le_advertisement"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Icomponents/bluepad32/include \
        tests/test_bt_le_hid.c components/bluepad32/bt/uni_bt_le_hid.c \
        -o "${test_dir}/test_bt_le_hid"
    "${test_dir}/test_bt_le_hid"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gb_input.c main/gb_input.c \
        -o "${test_dir}/test_gb_input"
    "${test_dir}/test_gb_input"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gb_input_buffer.c main/gb_input.c \
        -o "${test_dir}/test_gb_input_buffer"
    "${test_dir}/test_gb_input_buffer"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        -Itests/keyboard_stubs -Icomponents/bluepad32/include -Icomponents/btstack/src \
        tests/test_gb_keyboard_hid.c main/gb_input.c \
        components/bluepad32/parser/uni_hid_parser.c \
        components/bluepad32/parser/uni_hid_parser_keyboard.c \
        components/bluepad32/controller/uni_gamepad.c \
        components/btstack/src/btstack_hid_parser.c components/btstack/src/btstack_util.c \
        -o "${test_dir}/test_gb_keyboard_hid"
    "${test_dir}/test_gb_keyboard_hid"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        -Itests/keyboard_stubs -Icomponents/bluepad32/include -Icomponents/btstack/src \
        tests/test_xiaomi_remote_hid.c main/gb_input.c \
        components/bluepad32/parser/uni_hid_parser.c \
        components/bluepad32/parser/uni_hid_parser_keyboard.c \
        components/bluepad32/controller/uni_gamepad.c \
        components/btstack/src/btstack_hid_parser.c components/btstack/src/btstack_util.c \
        -o "${test_dir}/test_xiaomi_remote_hid"
    "${test_dir}/test_xiaomi_remote_hid"
    "${CC:-cc}" -std=c11 -O2 -Wall -Wextra -Werror \
        -Itests/keyboard_stubs -Icomponents/bluepad32/include -Icomponents/btstack/src \
        tests/test_gb_gamepad_hid.c components/bluepad32/parser/uni_hid_parser.c \
        components/bluepad32/parser/uni_hid_parser_standard.c \
        components/bluepad32/controller/uni_gamepad.c \
        components/btstack/src/btstack_hid_parser.c components/btstack/src/btstack_util.c \
        -o "${test_dir}/test_gb_gamepad_hid"
    "${test_dir}/test_gb_gamepad_hid"
    "${CC:-cc}" -std=c11 -O2 -Wall -Wextra -Werror -DCONFIG_BLUEPAD32_MAX_DEVICES=1 \
        -Itests/keyboard_stubs -Icomponents/bluepad32/include -Icomponents/btstack/src \
        tests/test_bt_le_recovery.c components/bluepad32/bt/uni_bt_le_hid.c \
        components/btstack/src/btstack_util.c -o "${test_dir}/test_bt_le_recovery"
    "${test_dir}/test_bt_le_recovery"
    "${CC:-cc}" -std=c11 -O2 -Wall -Wextra -Werror -Icomponents/bluepad32/include \
        tests/test_iine_protocol.c components/bluepad32/parser/uni_iine_protocol.c \
        -o "${test_dir}/test_iine_protocol"
    "${test_dir}/test_iine_protocol" tests/fixtures/l1241_fw2702_input.txt
    "${CC:-cc}" -std=c11 -O2 -Wall -Wextra -Werror -DCONFIG_BLUEPAD32_MAX_DEVICES=1 \
        -Itests/keyboard_stubs -Icomponents/bluepad32/include -Icomponents/btstack/src \
        tests/test_bt_le_iine.c components/bluepad32/parser/uni_iine_protocol.c \
        components/btstack/src/btstack_util.c -o "${test_dir}/test_bt_le_iine"
    "${test_dir}/test_bt_le_iine"
    for target in ESP32C3 ESP32; do
        "${CC:-cc}" -std=c11 -O2 -Wall -Wextra -Werror \
            -DCONFIG_BLUEPAD32_MAX_DEVICES=1 "-DCONFIG_IDF_TARGET_${target}=1" \
            -Itests/keyboard_stubs -Icomponents/bluepad32/include -Icomponents/btstack/src \
            tests/test_bt_setup.c -o "${test_dir}/test_bt_setup_${target}"
        "${test_dir}/test_bt_setup_${target}"
    done
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gb_name.c main/gb_name.c \
        -o "${test_dir}/test_gb_name"
    "${test_dir}/test_gb_name"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gb_pixels.c main/gb_pixels.c \
        -o "${test_dir}/test_gb_pixels"
    "${test_dir}/test_gb_pixels"
    "${CXX:-c++}" -std=c++17 -O2 -Wall -Wextra -Werror -Wno-unused-parameter \
        -Itests/stubs -Icomponents/gb_core/include -Icomponents/gb_core/gb \
        tests/test_gb_render.cpp tests/stubs/sdfat_stub.cpp \
        -o "${test_dir}/test_gb_render"
    "${test_dir}/test_gb_render"
    "${CXX:-c++}" -std=c++17 -O2 -Wall -Wextra -Werror -Wno-unused-parameter \
        -Itests/stubs -Icomponents/gb_core/include -Icomponents/gb_core/gb \
        tests/test_gb_timing.cpp tests/stubs/sdfat_stub.cpp \
        -o "${test_dir}/test_gb_timing"
    "${test_dir}/test_gb_timing"
    "${CXX:-c++}" -std=c++17 -O2 -Wall -Wextra -Werror -Wno-unused-parameter \
        -Itests/stubs -Icomponents/gb_core/include -Icomponents/gb_core/gb \
        tests/test_gb_rom_mapping.cpp tests/stubs/sdfat_stub.cpp \
        -o "${test_dir}/test_gb_rom_mapping"
    "${test_dir}/test_gb_rom_mapping"
    "${CXX:-c++}" -std=c++17 -O0 -Wall -Wextra -Werror -Wno-unused-parameter \
        -Itests/stubs -Icomponents/gb_core/include -Icomponents/gb_core/gb \
        tests/test_gbc_render.cpp tests/stubs/sdfat_stub.cpp \
        -o "${test_dir}/test_gbc_render"
    "${test_dir}/test_gbc_render"
    "${CC:-cc}" -std=c11 -O2 -Wall -Wextra -Werror \
        -DMINIGB_APU_AUDIO_FORMAT_S16SYS=1 -DAUDIO_SAMPLE_RATE=16000 \
        -Icomponents/minigb_apu tests/test_gb_audio.c \
        components/minigb_apu/minigb_apu.c -o "${test_dir}/test_gb_audio"
    "${test_dir}/test_gb_audio"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gb_pacing.c main/gb_audio_pacing.c main/gb_frame_pacing.c \
        -o "${test_dir}/test_gb_pacing"
    "${test_dir}/test_gb_pacing"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror \
        -Itests/stubs -Imain -Icomponents/gb_core/include \
        tests/test_gb_saves_cleanup.c -o "${test_dir}/test_gb_saves_cleanup"
    "${test_dir}/test_gb_saves_cleanup"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror \
        -Itests/stubs -Imain -Icomponents/gb_core/include \
        tests/test_gb_saves_recovery.c -o "${test_dir}/test_gb_saves_recovery"
    "${test_dir}/test_gb_saves_recovery"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror \
        -Itests/stubs -Imain -Icomponents/gb_core/include \
        tests/test_gb_storage.c main/gb_name.c -o "${test_dir}/test_gb_storage"
    "${test_dir}/test_gb_storage"
    "${CC:-cc}" -std=c11 -Wall -Wextra -Werror -Imain \
        tests/test_gb_boot.c main/gb_boot.c main/gb_pixels.c -o "${test_dir}/test_gb_boot"
    (cd "${test_dir}" && ./test_gb_boot)
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_gb_web_delete.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_home_menu.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_menu_navigation.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_game_orientation.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_display_orientation.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_gatt_ccc_discovery.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_ui_font.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_deep_sleep_contract.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_check_repo.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_verify_firmware.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_package_gameboy_release.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_pack_roms.py
    PYTHONDONTWRITEBYTECODE=1 python3 tests/test_gameboy_layout.py
    rm -rf "${test_dir}"
    echo "Host tests: PASS"
}

run_firmware_checks() (
    local validation_build_dir

    if ! command -v idf.py >/dev/null 2>&1; then
        echo "ERROR: idf.py is not available; activate ESP-IDF 5.5.3 first." >&2
        return 1
    fi

    validation_build_dir="$(mktemp -d /tmp/ai-passport-firmware.XXXXXX)"
    trap 'case "${validation_build_dir}" in /tmp/ai-passport-firmware.*) rm -rf -- "${validation_build_dir}" ;; esac' EXIT

    SDKCONFIG_DEFAULTS="${repo_root}/sdkconfig.defaults" \
        idf.py -B "${validation_build_dir}" \
        -D "SDKCONFIG=${validation_build_dir}/sdkconfig" build
    idf.py -B "${validation_build_dir}" merge-bin \
        -o "${validation_build_dir}/FoloToy-AI-Passport-full.bin"
    python3 tools/verify_firmware.py "${validation_build_dir}"
    mkdir -p "${repo_root}/build"
    python3 tools/package_gameboy_release.py \
        --build-dir "${validation_build_dir}" \
        --output "${repo_root}/build/FoloToy-GameBoy-8MB-clean.bin"
    install -m 0644 \
        "${validation_build_dir}/FoloToy-AI-Passport-full.bin" \
        "${repo_root}/build/FoloToy-AI-Passport-full.bin"
    echo "Firmware build: PASS"
)

cd "${repo_root}"
case "${mode}" in
    --all)
        run_static_checks
        run_firmware_checks
        ;;
    --static)
        run_static_checks
        ;;
    --firmware)
        run_firmware_checks
        ;;
    *)
        usage
        exit 2
        ;;
esac
