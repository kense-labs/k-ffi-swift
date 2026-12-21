namespace ffi_swift;

import std;
import .internal.ffi_swift_core;

struct SwiftObject {
    strong:    i64  = 1,
    deiniting: bool = false,
    max_rc:    i64  = 8,
}

struct ArcResult {
    ok:           bool = false,
    rc:           i64  = 0,
    strong_after: i64  = 0,
}

inline fn swift_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "cannot retain deinitialized or deiniting Swift object"; }
    return "ARC strong reference count overflow";
}

inline fn retain_object(obj: SwiftObject&) -> ArcResult {
    if obj.deiniting || obj.strong <= 0 {
        return ArcResult { ok: false, rc: 1, strong_after: obj.strong };
    }
    if !ffi_swift_core::within_rc_limit(obj.strong, obj.max_rc) {
        return ArcResult { ok: false, rc: 2, strong_after: obj.strong };
    }
    obj.strong += 1;
    return ArcResult { ok: true, rc: 0, strong_after: obj.strong };
}

inline fn release_object(obj: SwiftObject&) -> i64 {
    if obj.strong <= 0 { return 1; }
    obj.strong -= 1;
    if obj.strong == 0 { obj.deiniting = true; }
    return 0;
}
