namespace ffi_jni;

import std;
import .internal.ffi_jni_core;

struct JniEnv {
    pending_exc: i64 = 0,
    local_refs:  i64 = 0,
    local_cap:   i64 = 4,
    calls:       i64 = 0,
}

struct MethodReply {
    ok:         bool = false,
    rc:         i64  = 0,
    result_ref: i64  = 0,
}

inline fn jni_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "pending Java exception must be cleared before JNI call"; }
    if rc == 2 { return "null JNI object or invalid method id"; }
    return "JNI local reference frame exhausted";
}

inline fn call_method(env: JniEnv&, obj_id: i64, method_id: i64) -> MethodReply {
    if env.pending_exc != 0 {
        return MethodReply { ok: false, rc: 1, result_ref: 0 };
    }
    if !ffi_jni_core::ids_valid(obj_id, method_id) {
        return MethodReply { ok: false, rc: 2, result_ref: 0 };
    }
    if env.local_refs >= env.local_cap {
        return MethodReply { ok: false, rc: 3, result_ref: 0 };
    }
    env.local_refs += 1;
    env.calls += 1;
    return MethodReply { ok: true, rc: 0, result_ref: obj_id * 100 + method_id };
}
