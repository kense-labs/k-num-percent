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
