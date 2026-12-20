import std;
import ecosystem_mirror from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let ps: const i64[2] = [10, 20];
    let vs: const i64[2] = [1, 2];
    var idx: i64 = 0;
    let qps: const i64[4]  = [0, 10, 20, 30];
    let qvs: const i64[2]  = [1, 2];
    let v0s: const bool[2] = [false, true];
    for pi in 0..4 {
        for vi in 0..2 {
            for bi in 0..2 {
                let vf: const bool[2] = [v0s[bi], true];
                let hit0 = qps[pi] == 10 && qvs[vi] == 1 && v0s[bi];
                let hit1 = qps[pi] == 20 && qvs[vi] == 2;
                let exp = hit0 || hit1;
                let r = ecosystem_mirror::locate_copy(ps[..], vs[..], vf[..], 2, qps[pi], qvs[vi]);
                let post = if exp { r.rc == 0 && r.mirror_slot >= 0 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
