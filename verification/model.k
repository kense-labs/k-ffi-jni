import std;
import ffi_jni from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for exc in 0..2 {
        for refs in 0..4 {
            for obj in 0..2 {
                for mid in 0..2 {
                    var env = ffi_jni::JniEnv { pending_exc: exc, local_refs: refs, local_cap: 3, .. };
                    let exp = exc == 0 && obj > 0 && mid > 0 && refs < 3;
                    let r = ffi_jni::call_method(env, obj, mid);
                    let post = if exp {
                        r.rc == 0 && env.local_refs == refs + 1 && env.calls == 1
                    } else {
                        r.rc > 0 && env.local_refs == refs && env.calls == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
