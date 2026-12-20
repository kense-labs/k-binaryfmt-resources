import std;
import binaryfmt_resources from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rt = binaryfmt_resources::ResourceTable { .. };
    let tps = [3, 16, 99];
    let ids = [1, 2, 3];
    for rep in 0..2 {
        for ti in 0..3 {
            for ii in 0..3 {
                let tp = tps[ti];
                let id = ids[ii];
                let exp = tp == 3 && id == 1;
                let r = binaryfmt_resources::open_resource(rt, tp, id);
                let post = if exp { r.rc == 0 && r.offset == 16 && r.len == 32 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
