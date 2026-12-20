import std;
import ffi_jni from "..";

fn main() {
    var env = ffi_jni::JniEnv { local_cap: 2, .. };
    let r1 = ffi_jni::call_method(env, 3, 7);
    assert(r1.ok && r1.result_ref == 307 && env.local_refs == 1);

    env.pending_exc = 1;
    let blocked = ffi_jni::call_method(env, 3, 7);
    assert(!blocked.ok && blocked.rc == 1);
    assert(ffi_jni::jni_diagnostic(blocked.rc) == "pending Java exception must be cleared before JNI call");

    env.pending_exc = 0;
    assert(ffi_jni::call_method(env, 3, 8).ok);
    let full = ffi_jni::call_method(env, 3, 9);
    assert(!full.ok && full.rc == 3);
    assert(ffi_jni::jni_diagnostic(2) == "null JNI object or invalid method id");
    assert(ffi_jni::jni_diagnostic(99) == "JNI local reference frame exhausted");
    let e2 = ffi_jni::call_method(env, 0, 7);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
