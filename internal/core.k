namespace core;

import std;

fn can_retain(strong: i64, deiniting: bool, max_rc: i64) -> bool {
    return !deiniting && strong > 0 && strong < max_rc;
}
