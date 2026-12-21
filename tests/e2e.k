import std;
import num_percent from "..";

fn main() {
    var out: i64 = 0;
    // 01: 12.5% (1250 bps) of 200 = 25; 100% (10000 bps) = total
    assert(num_percent::percent_of(200, 1250, out) == 0 && out == 25);
    assert(num_percent::percent_of(200, 10000, out) == 0 && out == 200);
    var sh = num_percent::PercentShare { .. };
    assert(num_percent::split_share(101, 5000, sh) == 0 && sh.amount == 51 && sh.complement == 50);

    // 02: out of range bps diagnostic
    let rc_b = num_percent::percent_of(100, 10001, out);
    assert(rc_b == 2 && num_percent::percent_diagnostic(rc_b) == "basis points out of range 0..10000");

    // 03: 0% yields 0
    assert(num_percent::percent_of(999, 0, out) == 0 && out == 0);

    // 04: negative total diagnostic
    let rc_neg = num_percent::percent_of(-1, 5000, out);
    assert(rc_neg == 1 && num_percent::percent_diagnostic(rc_neg) == "negative total or overflow");
    assert(num_percent::percent_diagnostic(0) == "ok");

    // 05: apply_markup, apply_discount, ratio_to_bps, percent_change_bps, bps_to_f64
    assert(num_percent::apply_markup(200, 1500, out) == 0 && out == 230);
    assert(num_percent::apply_discount(200, 1500, out) == 0 && out == 170);
    assert(num_percent::ratio_to_bps(1, 4, out) == 0 && out == 2500);
    assert(num_percent::ratio_to_bps(1, 0, out) == 1);
    assert(num_percent::percent_change_bps(200, 250, out) == 0 && out == 2500);
    assert(num_percent::percent_change_bps(200, 150, out) == 0 && out == -2500);
    assert(num_percent::bps_to_f64(2500) == 0.25);
    print("E2E OK");
}
