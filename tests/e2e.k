import std;
import ecosystem_mirror from "..";

fn main() {
    let ps: const i64[2]  = [10, 20];
    let vs: const i64[2]  = [1, 1];
    let ok: const bool[2] = [false, true];
    let r = ecosystem_mirror::locate_copy(ps[..], vs[..], ok[..], 2, 20, 1);
    assert(r.ok && r.mirror_slot == 1);

    let unv = ecosystem_mirror::locate_copy(ps[..], vs[..], ok[..], 2, 10, 1);
    assert(!unv.ok && unv.rc == 2);
    assert(ecosystem_mirror::mirror_diagnostic(unv.rc) == "verified_mirror_copy_not_found");

    let e1 = ecosystem_mirror::locate_copy(ps[..], vs[..], ok[..], 2, 0, 1);
    assert(!e1.ok && e1.rc == 1);
    assert(ecosystem_mirror::mirror_diagnostic(0) == "ok");
    assert(ecosystem_mirror::mirror_diagnostic(1) == "invalid_package_or_version_query");
    print("E2E OK");
}
