import std;
import ffi_swift from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for strong in 0..5 {
        for deinit in 0..2 {
            for rep in 0..2 {
                var obj = ffi_swift::SwiftObject { strong: strong, deiniting: deinit == 1, max_rc: 3 };
                let exp = deinit == 0 && strong > 0 && strong < 3;
                let r = ffi_swift::retain_object(obj);
                let post = if exp {
                    r.rc == 0 && r.strong_after == strong + 1 && obj.strong == strong + 1
                } else {
                    r.rc > 0 && obj.strong == strong
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
