namespace sim_buoyancy;

import std;
import .internal.sim_buoyancy_core;

struct BuoyancySpec {
    bottom_y:      i64 = 0,
    height:        i64 = 10,
    base_area:     i64 = 4,
    water_y:       i64 = 5,
    fluid_density: i64 = 1000,
}

struct BuoyancyResult {
    ok:            bool = false,
    rc:            i64  = 0,
    displaced_vol: i64  = 0,
    buoyant_force: i64  = 0,
}

inline fn buoyancy_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_body_geometry"; }
    if rc == 2 { return "invalid_fluid_density"; }
    return "unknown_error";
}

inline fn displaced_volume(req: BuoyancySpec&) -> BuoyancyResult {
    if req.height <= 0 || req.base_area <= 0 {
        return BuoyancyResult { ok: false, rc: 1, .. };
    }
    if req.fluid_density <= 0 {
        return BuoyancyResult { ok: false, rc: 2, .. };
    }
    let sub_h = sim_buoyancy_core::clamp_submerged(req.water_y - req.bottom_y, req.height);
    let vol = sub_h * req.base_area;
    return BuoyancyResult { ok: true, rc: 0, displaced_vol: vol, buoyant_force: vol * req.fluid_density };
}
