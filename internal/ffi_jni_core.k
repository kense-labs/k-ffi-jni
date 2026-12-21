namespace ffi_jni_core;

import std;

inline fn ids_valid(obj_id: i64, method_id: i64) -> bool {
    return obj_id > 0 && method_id > 0;
}
