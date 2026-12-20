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
    print("E2E OK");
}
