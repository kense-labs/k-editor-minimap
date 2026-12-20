import std;
import editor_minimap from "..";

fn main() {
    let r = editor_minimap::sample_lines(200, 40, 100, 50);
    assert(r.ok && r.slider_h == 10 && r.slider_y == 25 && r.stride == 4);

    let bad = editor_minimap::sample_lines(0, 20, 0, 50);
    assert(!bad.ok && bad.rc == 1);
    assert(editor_minimap::minimap_diagnostic(bad.rc) == "invalid_minimap_metrics");

    let small = editor_minimap::sample_lines(10, 50, 0, 20);
    assert(small.ok && small.slider_h == 20 && small.slider_y == 0 && small.stride == 1);
    assert(editor_minimap::minimap_diagnostic(0) == "ok");
    assert(editor_minimap::minimap_diagnostic(1) == "invalid_minimap_metrics");
    assert(editor_minimap::minimap_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
