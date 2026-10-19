#include "gb_pixels.h"
#include <string.h>

int gb_video_width(bool enlarged, uint8_t orientation) {
    return orientation ? (enlarged ? 240 : GB_HEIGHT) : (enlarged ? 240 : GB_WIDTH);
}

int gb_video_height(bool enlarged, uint8_t orientation) {
    return orientation ? (enlarged ? 266 : GB_WIDTH) : (enlarged ? 216 : GB_HEIGHT);
}

void gb_video_source(int x, int y, bool enlarged, uint8_t orientation, int *sx, int *sy) {
    int width = gb_video_width(enlarged, orientation);
    int height = gb_video_height(enlarged, orientation);
    if (orientation == GB_VIDEO_LANDSCAPE) {
        *sx = y * GB_WIDTH / height;
        *sy = GB_HEIGHT - 1 - x * GB_HEIGHT / width;
    } else if (orientation == GB_VIDEO_LANDSCAPE_FLIPPED) {
        *sx = GB_WIDTH - 1 - y * GB_WIDTH / height;
        *sy = x * GB_HEIGHT / width;
    } else {
        *sx = x * GB_WIDTH / width;
        *sy = y * GB_HEIGHT / height;
    }
}

void gb_pixels_rotated_row(const uint8_t *frame, int y, bool enlarged,
                           uint8_t orientation, uint16_t *wire) {
    int fixed_x, fixed_y;
    gb_video_source(0, y, enlarged, orientation, &fixed_x, &fixed_y);
    for (int x = 0; x < gb_video_width(enlarged, orientation); x++) {
        int sx = fixed_x, sy = fixed_y;
        if (orientation) {
            sy = enlarged ? x * 3 / 5 : x;
            if (orientation == GB_VIDEO_LANDSCAPE) sy = GB_HEIGHT - 1 - sy;
        } else sx = enlarged ? x * 2 / 3 : x;
        wire[x] = __builtin_bswap16(gb_pixel_rgb565(gb_pixel_shade(frame, sx, sy)));
    }
}

void gb_pixels_color_row(const uint8_t *indices, const uint16_t *colors,
                         uint8_t blank, int y, uint8_t orientation, uint16_t *wire) {
    int fixed_x, fixed_y;
    gb_video_source(0, y, true, orientation, &fixed_x, &fixed_y);
    for (int x = 0; x < 240; x++) {
        int sx = fixed_x, sy = fixed_y;
        if (orientation) {
            sy = x * 3 / 5;
            if (orientation == GB_VIDEO_LANDSCAPE) sy = GB_HEIGHT - 1 - sy;
        } else sx = x * 2 / 3;
        uint8_t index = indices[sy * GB_WIDTH + sx];
        wire[x] = colors[index <= blank ? index : blank];
    }
}

uint8_t gb_pixel_shade(const uint8_t *frame, int x, int y) {
    return (frame[y * (GB_WIDTH / 4) + x / 4] >> ((x % 4) * 2)) & 3;
}

uint16_t gb_pixel_rgb565(uint8_t shade) {
    static const uint16_t colors[4] = {GB_LCD_LIGHT, GB_LCD_MID, GB_LCD_SHADE, GB_LCD_DARK};
    return colors[shade & 3];
}

int gb_pixel_source_x(int dest_x, bool enlarged) {
    return enlarged ? dest_x * GB_WIDTH / 240 : dest_x;
}

int gb_pixel_source_y(int dest_y, bool enlarged) {
    return enlarged ? dest_y * GB_HEIGHT / 216 : dest_y;
}

void gb_pixels_expand_row_3_2(const uint8_t packed[GB_WIDTH / 4], uint16_t wire[240]) {
    const uint16_t colors[4] = {
        __builtin_bswap16(gb_pixel_rgb565(0)),
        __builtin_bswap16(gb_pixel_rgb565(1)),
        __builtin_bswap16(gb_pixel_rgb565(2)),
        __builtin_bswap16(gb_pixel_rgb565(3)),
    };
    for (int i = 0; i < GB_WIDTH / 4; i++) {
        uint8_t pixels = packed[i];
        uint16_t *out = wire + i * 6;
        out[0] = out[1] = colors[pixels & 3];
        out[2] = colors[(pixels >> 2) & 3];
        out[3] = out[4] = colors[(pixels >> 4) & 3];
        out[5] = colors[pixels >> 6];
    }
}

bool gb_pixels_strip_changed(const uint8_t *frame, const uint8_t *previous,
                             int first_dest_row, int dest_rows, bool enlarged) {
    const int first = gb_pixel_source_y(first_dest_row, enlarged);
    const int last = gb_pixel_source_y(first_dest_row + dest_rows - 1, enlarged);
    for (int sy = first; sy <= last; sy++) {
        const int offset = sy * (GB_WIDTH / 4);
        if (memcmp(frame + offset, previous + offset, GB_WIDTH / 4) != 0) return true;
    }
    return false;
}
