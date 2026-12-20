import std;
import integration_calendar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tmins = [100, 200, 250];
    let sts = [200, 410, 429];
    for ti in 3 {
        for si in 3 {
            let r = integration_calendar::list_events(tmins[ti], 200, 12, 10, sts[si], 8);
            let win_ok = tmins[ti] < 200;
            let exp = win_ok && sts[si] == 200;
            let post = if exp {
                r.rc == 0 && r.events == 10 && r.has_more && !r.needs_full_resync
            } else if win_ok && sts[si] == 410 {
                r.rc == 2 && r.needs_full_resync
            } else if win_ok && sts[si] == 429 {
                r.rc == 3 && r.retry_after_sec == 8
            } else {
                r.rc == 1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
