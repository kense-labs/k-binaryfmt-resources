namespace binaryfmt_resources_core;

import std;

inline fn fits(total: i64, off: i64, sz: i64) -> bool {
    return off >= 0 && sz > 0 && off <= total && sz <= total - off;
}
