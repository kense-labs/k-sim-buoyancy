namespace sim_buoyancy_core;

import std;

inline fn clamp_submerged(raw: i64, h: i64) -> i64 {
    if raw <= 0 { return 0; }
    if raw >= h { return h; }
    return raw;
}
