namespace ffi_swift_core;

import std;

inline fn within_rc_limit(strong: i64, max_rc: i64) -> bool {
    return strong < max_rc;
}
