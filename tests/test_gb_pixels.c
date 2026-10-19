#include <assert.h>
#include <string.h>
#include "gb_pixels.h"

int main(void) {
    uint8_t frame[GB_FRAME_BYTES] = {0};
    frame[0] = 0xe4;
    for (int x = 0; x < 4; x++) assert(gb_pixel_shade(frame, x, 0) == x);
    assert(gb_pixel_rgb565(0) == 0x9dc2);
    assert(gb_pixel_rgb565(1) == 0x8d42);
    assert(gb_pixel_rgb565(2) == 0x3306);
    assert(gb_pixel_rgb565(3) == 0x09c2);
    assert(gb_pixel_source_x(239, true) == 159);
    assert(gb_pixel_source_y(215, true) == 143);
    assert(gb_pixel_source_x(159, false) == 159);
    uint8_t row[GB_WIDTH / 4];
    uint16_t scaled[242];
    scaled[0] = 0x1234;
    scaled[241] = 0xabcd;
    for (int pattern = 0; pattern < 256; pattern++) {
        memset(row, pattern, sizeof(row));
        gb_pixels_expand_row_3_2(row, scaled + 1);
        for (int x = 0; x < 240; x++) {
            int source_x = gb_pixel_source_x(x, true);
            uint8_t shade = (row[source_x / 4] >> ((source_x % 4) * 2)) & 3;
            assert(scaled[x + 1] == __builtin_bswap16(gb_pixel_rgb565(shade)));
        }
    }
    for (int x = 0; x < (int)sizeof(row); x++) row[x] = (uint8_t)(x * 37 + 11);
    gb_pixels_expand_row_3_2(row, scaled + 1);
    for (int x = 0; x < 240; x++) {
        int source_x = gb_pixel_source_x(x, true);
        uint8_t shade = (row[source_x / 4] >> ((source_x % 4) * 2)) & 3;
        assert(scaled[x + 1] == __builtin_bswap16(gb_pixel_rgb565(shade)));
    }
    assert(scaled[0] == 0x1234 && scaled[241] == 0xabcd);
    uint8_t previous[GB_FRAME_BYTES] = {0};
    memset(frame, 0, sizeof(frame));
    assert(!gb_pixels_strip_changed(frame, previous, 0, 20, true));
    frame[0] = 1;
    assert(gb_pixels_strip_changed(frame, previous, 0, 20, true));
    assert(!gb_pixels_strip_changed(frame, previous, 20, 20, true));
    frame[0] = 0;
    frame[(GB_HEIGHT - 1) * (GB_WIDTH / 4)] = 1;
    assert(gb_pixels_strip_changed(frame, previous, 200, 16, true));
    assert(!gb_pixels_strip_changed(frame, previous, 0, 20, true));
    assert(gb_pixels_strip_changed(frame, previous, 143, 1, false));
    uint8_t indices[GB_WIDTH * GB_HEIGHT];
    uint16_t colors[65];
    for (int i = 0; i < 65; i++) colors[i] = (uint16_t)(i * 503);
    for (int y = 0; y < GB_HEIGHT; y++) for (int x = 0; x < GB_WIDTH; x++) {
        int offset = y * (GB_WIDTH / 4) + x / 4;
        int shift = (x % 4) * 2;
        uint8_t shade = (uint8_t)((x * 7 + y * 3) & 3);
        frame[offset] = (frame[offset] & ~(3 << shift)) | (shade << shift);
        indices[y * GB_WIDTH + x] = (uint8_t)((x * 7 + y * 3) % 67);
    }
    for (int orientation = 0; orientation < GB_VIDEO_COUNT; orientation++) {
        for (int enlarged = 0; enlarged < 2; enlarged++) {
            int width = gb_video_width(enlarged, orientation);
            int height = gb_video_height(enlarged, orientation);
            assert(width <= 240 && height <= 320);
            bool seen[GB_WIDTH * GB_HEIGHT] = {false};
            for (int y = 0; y < height; y++) {
                scaled[0] = 0x1234; scaled[width + 1] = 0xabcd;
                gb_pixels_rotated_row(frame, y, enlarged, orientation, scaled + 1);
                for (int x = 0; x < width; x++) {
                    int sx, sy;
                    gb_video_source(x, y, enlarged, orientation, &sx, &sy);
                    int expected_x = orientation ? y * GB_WIDTH / height : x * GB_WIDTH / width;
                    int expected_y = orientation ? x * GB_HEIGHT / width : y * GB_HEIGHT / height;
                    if (orientation == GB_VIDEO_LANDSCAPE) expected_y = GB_HEIGHT - 1 - expected_y;
                    if (orientation == GB_VIDEO_LANDSCAPE_FLIPPED) expected_x = GB_WIDTH - 1 - expected_x;
                    assert(sx == expected_x && sy == expected_y);
                    assert(sx >= 0 && sx < GB_WIDTH && sy >= 0 && sy < GB_HEIGHT);
                    seen[sy * GB_WIDTH + sx] = true;
                    assert(scaled[x + 1] == __builtin_bswap16(gb_pixel_rgb565((sx * 7 + sy * 3) & 3)));
                }
                assert(scaled[0] == 0x1234 && scaled[width + 1] == 0xabcd);
                if (enlarged) {
                    gb_pixels_color_row(indices, colors, 64, y, orientation, scaled + 1);
                    for (int x = 0; x < width; x++) {
                        int sx, sy;
                        gb_video_source(x, y, true, orientation, &sx, &sy);
                        int index = (sx * 7 + sy * 3) % 67;
                        assert(scaled[x + 1] == colors[index <= 64 ? index : 64]);
                    }
                    assert(scaled[0] == 0x1234 && scaled[width + 1] == 0xabcd);
                }
            }
            for (int i = 0; i < GB_WIDTH * GB_HEIGHT; i++) assert(seen[i]);
        }
    }
    return 0;
}
