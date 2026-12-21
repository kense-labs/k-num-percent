namespace num_percent;
import std;
import .internal.num_percent_core;

struct PercentShare {
    amount:     i64 = 0,
    complement: i64 = 0,
}

inline fn percent_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative total or overflow"; }
    return "basis points out of range 0..10000";
}

inline fn percent_of(total: i64, bps: i64, out: i64&) -> i64 {
    out = 0;
    if total < 0 || total > 100000000000 {
        return 1;
    }
    if bps < 0 || bps > 10000 {
        return 2;
    }
    out = num_percent_core::bps_round_half_up(total, bps);
    return 0;
}

inline fn split_share(total: i64, bps: i64, out: PercentShare&) -> i64 {
    out = PercentShare { .. };
    var part: i64 = 0;
    let rc = percent_of(total, bps, part);
    if rc != 0 { return rc; }
    out = PercentShare { amount: part, complement: total - part };
    return 0;
}

inline fn apply_markup(total: i64, bps: i64, out: i64&) -> i64 {
    out = 0;
    var delta: i64 = 0;
    let rc = percent_of(total, bps, delta);
    if rc != 0 { return rc; }
    out = total + delta;
    return 0;
}

inline fn apply_discount(total: i64, bps: i64, out: i64&) -> i64 {
    out = 0;
    var delta: i64 = 0;
    let rc = percent_of(total, bps, delta);
    if rc != 0 { return rc; }
    out = total - delta;
    return 0;
}

inline fn ratio_to_bps(part: i64, total: i64, out_bps: i64&) -> i64 {
    out_bps = 0;
    if total <= 0 || part < 0 || part > 100000000000 { return 1; }
    out_bps = (part * 10000 + (total >> 1)) / total;
    return 0;
}

inline fn percent_change_bps(old_val: i64, new_val: i64, out_bps: i64&) -> i64 {
    out_bps = 0;
    if old_val <= 0 || old_val > 100000000000 { return 1; }
    let diff = new_val - old_val;
    let neg = diff < 0;
    let mag = if neg { -diff } else { diff };
    if mag > 100000000000 { return 1; }
    let bps = (mag * 10000 + (old_val >> 1)) / old_val;
    out_bps = if neg { -bps } else { bps };
    return 0;
}

inline fn bps_to_f64(bps: i64) -> f64 {
    return (bps as f64) * 0.0001;
}
