namespace num_percent_core;
import std;

inline fn bps_round_half_up(total: i64, bps: i64) -> i64 {
    return (total * bps + 5000) / 10000;
}
