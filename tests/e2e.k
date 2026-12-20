import std;
import binaryfmt_resources from "..";

fn main() {
    let rt = binaryfmt_resources::ResourceTable { .. };
    let r = binaryfmt_resources::open_resource(rt, 3, 1);
    assert(r.ok && r.offset == 16 && r.len == 32);

    let oob = binaryfmt_resources::open_resource(rt, 16, 2);
    assert(!oob.ok && oob.rc == 2);
    assert(binaryfmt_resources::resources_diagnostic(oob.rc) == "resource data slice exceeds resource section bounds");

    assert(!binaryfmt_resources::open_resource(rt, 3, 2).ok);
    print("E2E OK");
}
