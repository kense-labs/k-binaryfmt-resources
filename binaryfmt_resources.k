namespace binaryfmt_resources;

import std;
import .internal.binaryfmt_resources_core;

struct ResourceTable {
    section_len: i64    = 128,
    count:       i64    = 2,
    types:       i64[8] = [3, 16, 0, 0, 0, 0, 0, 0], // 3=RT_ICON, 16=RT_VERSION
    ids:         i64[8] = [1, 2, 0, 0, 0, 0, 0, 0],
    offs:        i64[8] = [16, 100, 0, 0, 0, 0, 0, 0],
    lens:        i64[8] = [32, 64, 0, 0, 0, 0, 0, 0], // entry 1 overflows 128!
}

struct ResourceView {
    ok:     bool = false,
    rc:     i64  = 0,
    offset: i64  = 0,
    len:    i64  = 0,
}

inline fn resources_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "resource not found"; }
    return "resource data slice exceeds resource section bounds";
}

inline fn open_resource(t: const ResourceTable&, type_id: i64, res_id: i64) -> ResourceView {
    for i in 0..8 {
        if i >= t.count { break; }
        if t.types[i] == type_id && t.ids[i] == res_id {
            if !binaryfmt_resources_core::fits(t.section_len, t.offs[i], t.lens[i]) {
                return ResourceView { ok: false, rc: 2, .. };
            }
            return ResourceView { ok: true, rc: 0, offset: t.offs[i], len: t.lens[i] };
        }
    }
    return ResourceView { ok: false, rc: 1, .. };
}
