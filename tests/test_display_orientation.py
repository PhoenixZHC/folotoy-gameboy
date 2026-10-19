"""Run production display functions with a checked LCD strip sink."""
from pathlib import Path
import os
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
source = (ROOT / 'main/gb_display.c').read_text(encoding='utf-8')


def extract(signature):
    start = source.index(signature)
    return source[start:source.index('\n}', start) + 2]


code = r'''
#include <assert.h>
#include <string.h>
#include <stdatomic.h>
#include "gb_pixels.h"
typedef int esp_err_t;
enum { ESP_OK, ESP_ERR_INVALID_ARG, ESP_ERR_INVALID_STATE, ESP_ERR_TIMEOUT };
#define BSP_LCD_W 240
#define BSP_LCD_H 320
#define STRIP_ROWS 20
#define GB_PORT_COLOR_BLANK 64
static uint16_t buffer[240 * STRIP_ROWS + 2];
static uint16_t *s_strip = buffer + 1;
static uint8_t s_previous_frame[GB_FRAME_BYTES];
static bool s_ready, s_previous_valid, s_previous_enlarged;
static uint8_t s_orientation;
static atomic_uint s_completed;
static int transfers, covered_rows, next_row, expected_width, expected_height;
static int idle_error;
static const uint8_t *expected_frame;
static bool check_mono;
static int wait_frame_idle(void) { return idle_error; }
static int send_strip(int x, int y, int width, int rows) {
    assert(width == expected_width && x == (240 - width) / 2);
    assert(y == next_row && rows > 0 && rows <= STRIP_ROWS);
    assert(y + rows <= (320 + expected_height) / 2);
    assert(buffer[0] == 0x1234 && buffer[240 * STRIP_ROWS + 1] == 0xabcd);
    if (check_mono) for (int dy = 0; dy < rows; dy++) for (int dx = 0; dx < width; dx++) {
        int sx, sy;
        gb_video_source(dx, covered_rows + dy, s_previous_enlarged, s_orientation, &sx, &sy);
        assert(s_strip[dy * width + dx] == __builtin_bswap16(gb_pixel_rgb565(gb_pixel_shade(expected_frame, sx, sy))));
    }
    transfers++; covered_rows += rows; next_row += rows;
    return ESP_OK;
}
'''
for signature in ('esp_err_t gb_display_set_orientation(', 'esp_err_t gb_display_frame(',
                  'esp_err_t gb_display_color_frame('):
    code += '\n' + extract(signature) + '\n'
code += r'''
static void reset_sink(bool enlarged) {
    transfers = covered_rows = 0;
    expected_width = gb_video_width(enlarged, s_orientation);
    expected_height = gb_video_height(enlarged, s_orientation);
    next_row = (320 - expected_height) / 2;
    buffer[0] = 0x1234; buffer[240 * STRIP_ROWS + 1] = 0xabcd;
}
int main(void) {
    static uint8_t frame[GB_FRAME_BYTES], indices[GB_WIDTH * GB_HEIGHT], palette[64];
    for (int i = 0; i < GB_FRAME_BYTES; i++) frame[i] = (uint8_t)(i * 37);
    assert(gb_display_set_orientation(0) == ESP_ERR_INVALID_STATE);
    s_ready = true;
    assert(gb_display_set_orientation(GB_VIDEO_COUNT) == ESP_ERR_INVALID_ARG);
    s_previous_valid = true; idle_error = ESP_ERR_TIMEOUT;
    assert(gb_display_set_orientation(1) == ESP_ERR_TIMEOUT && s_orientation == 0 && s_previous_valid);
    idle_error = ESP_OK;
    for (int orientation = 0; orientation < GB_VIDEO_COUNT; orientation++) {
        for (int enlarged = 0; enlarged < 2; enlarged++) {
            assert(gb_display_set_orientation(orientation) == ESP_OK && !s_previous_valid);
            reset_sink(enlarged); s_previous_enlarged = enlarged;
            check_mono = true; expected_frame = frame;
            assert(gb_display_frame(frame, enlarged) == ESP_OK && covered_rows == expected_height);
            transfers = 0;
            assert(gb_display_frame(frame, enlarged) == ESP_OK && transfers == 0);
        }
        assert(gb_display_set_orientation(orientation) == ESP_OK);
        reset_sink(true); check_mono = false;
        assert(gb_display_color_frame(indices, palette, palette) == ESP_OK);
        assert(covered_rows == expected_height && !s_previous_valid);
    }
    assert(atomic_load(&s_completed) == GB_VIDEO_COUNT);
    return 0;
}
'''
out = Path(tempfile.mkdtemp(prefix='display-orientation-', dir=ROOT / 'build'))
unit = out / 'display.c'
unit.write_text(code, encoding='utf-8')
exe = out / ('display.exe' if os.name == 'nt' else 'display')
subprocess.run([os.getenv('CC', 'gcc'), '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror',
                '-Imain', str(unit), 'main/gb_pixels.c', '-o', str(exe)], cwd=ROOT, check=True)
subprocess.run([str(exe)], cwd=out, check=True)
print('Display orientation strips, idle failure and invalidation PASS')
