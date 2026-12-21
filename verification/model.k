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
    // Exercise apply_markup, apply_discount, ratio_to_bps, percent_change_bps, bps_to_f64
    var v: i64 = 0;
    let rc1 = num_percent::apply_markup(200, 1500, v);
    law(k, true, rc1 == 0, rc1 == 0 && v == 230);
    k += 1;
    let rc2 = num_percent::apply_discount(200, 1500, v);
    law(k, true, rc2 == 0, rc2 == 0 && v == 170);
    k += 1;
    let rc3 = num_percent::ratio_to_bps(1, 4, v);
    law(k, true, rc3 == 0, rc3 == 0 && v == 2500);
    k += 1;
    let rc4 = num_percent::percent_change_bps(200, 150, v);
    law(k, true, rc4 == 0, rc4 == 0 && v == -2500);
    k += 1;
    let f = num_percent::bps_to_f64(2500);
    law(k, true, f == 0.25, f == 0.25);
}
