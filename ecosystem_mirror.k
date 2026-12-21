namespace ecosystem_mirror;

import std;
import .internal.ecosystem_mirror_core;

struct MirrorHit {
    ok:          bool = false,
    rc:          i64  = 0,
    mirror_slot: i64  = -1,
}

inline fn mirror_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_package_or_version_query"; }
    return "verified_mirror_copy_not_found";
}

inline fn locate_copy(pkgs: const i64[:], vers: const i64[:], verified: const bool[:], n: i64, pkg_id: i64, ver: i64) -> MirrorHit {
    if !ecosystem_mirror_core::valid_req(pkg_id, ver) || n <= 0 || n > pkgs.len || n > vers.len || n > verified.len {
        return MirrorHit { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if pkgs[i] == pkg_id && vers[i] == ver && verified[i] {
            return MirrorHit { ok: true, rc: 0, mirror_slot: i };
        }
    }
    return MirrorHit { ok: false, rc: 2, .. };
}
