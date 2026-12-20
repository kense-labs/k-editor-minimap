import std;
import editor_minimap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tl_i in 0..3 {
        for top_i in 0..4 {
            for mh_i in 0..2 {
                let tl = if tl_i == 0 { 0 } else if tl_i == 1 { 40 } else { 100 };
                let top = if top_i == 0 { -1 } else if top_i == 1 { 0 } else if top_i == 2 { 20 } else { 60 };
                let mh = if mh_i == 0 { 0 } else { 20 };
                let exp = tl > 0 && mh > 0 && top >= 0 && top < tl;
                let r = editor_minimap::sample_lines(tl, 20, top, mh);
                let post = if exp {
                    let raw_h = (20 * mh) / tl;
                    let sh = if raw_h < 1 { 1 } else if raw_h > mh { mh } else { raw_h };
                    let sy = (top * mh) / tl;
                    let cy = if sy > mh - sh { mh - sh } else { sy };
                    r.rc == 0 && r.slider_h == sh && r.slider_y == cy && r.slider_y + r.slider_h <= mh
                } else {
                    r.rc == 1 && r.slider_h == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
