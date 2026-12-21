namespace editor_minimap;

import std;
import .internal.editor_minimap_core;

struct MinimapView {
    ok:       bool = false,
    rc:       i64  = 0,
    slider_y: i64  = 0,
    slider_h: i64  = 0,
    stride:   i64  = 1,
}

inline fn minimap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_minimap_metrics"; }
    return "unknown_error";
}

inline fn sample_lines(total_lines: i64, view_lines: i64, top_line: i64, map_h: i64) -> MinimapView {
    if total_lines <= 0 || view_lines <= 0 || map_h <= 0 || top_line < 0 || top_line >= total_lines {
        return MinimapView { ok: false, rc: 1, .. };
    }
    let stride = editor_minimap_core::max_i64(1, (total_lines + map_h - 1) / map_h);
    let raw_h = (view_lines * map_h) / total_lines;
    let slider_h = editor_minimap_core::min_i64(map_h, editor_minimap_core::max_i64(1, raw_h));
    let slider_y = (top_line * map_h) / total_lines;
    let clamped_y = editor_minimap_core::min_i64(slider_y, map_h - slider_h);
    return MinimapView { ok: true, rc: 0, slider_y: clamped_y, slider_h: slider_h, stride: stride };
}
