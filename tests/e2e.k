import std;
import ffi_swift from "..";

fn main() {
    var obj = ffi_swift::SwiftObject { strong: 1, deiniting: false, max_rc: 3 };
    let r1 = ffi_swift::retain_object(obj);
    assert(r1.ok && r1.strong_after == 2);
    assert(ffi_swift::release_object(obj) == 0);
    assert(ffi_swift::release_object(obj) == 0 && obj.deiniting);

    let dead = ffi_swift::retain_object(obj);
    assert(!dead.ok && dead.rc == 1);
    assert(ffi_swift::swift_diagnostic(dead.rc) == "cannot retain deinitialized or deiniting Swift object");
    assert(ffi_swift::swift_diagnostic(99) == "ARC strong reference count overflow");
    var obj2 = ffi_swift::SwiftObject { strong: 2, deiniting: false, max_rc: 2 };
    let ov = ffi_swift::retain_object(obj2);
    assert(!ov.ok && ov.rc == 2);
    print("E2E OK");
}
