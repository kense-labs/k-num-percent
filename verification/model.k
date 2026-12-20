import std;
import num_percent from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let totals:   i64[4] = [-1, 0, 100, 250];
    let bps_list: i64[6] = [-1, 0, 2500, 5000, 10000, 10001];
    for ti in 4 {
        for bi in 6 {
            let tot = totals[ti];
            let bps = bps_list[bi];
            let want = tot >= 0 && bps >= 0 && bps <= 10000;
            var got: i64 = -1;
            let rc = num_percent::percent_of(tot, bps, got);
            var ok = true;
            if want {
                if rc != 0 || got < 0 || got > tot { ok = false; }
                if bps == 0 && got != 0 { ok = false; }
                if bps == 10000 && got != tot { ok = false; }
            } else {
                if rc == 0 || got != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
