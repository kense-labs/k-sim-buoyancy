import std;
import sim_buoyancy from "..";

fn main() {
    var b = sim_buoyancy::BuoyancySpec { bottom_y: 0, height: 10, base_area: 4, water_y: 5, fluid_density: 1000 };
    let r = sim_buoyancy::displaced_volume(b);
    assert(r.ok && r.displaced_vol == 20 && r.buoyant_force == 20000);

    var dry = sim_buoyancy::BuoyancySpec { bottom_y: 20, height: 10, base_area: 4, water_y: 5, fluid_density: 1000 };
    let rd = sim_buoyancy::displaced_volume(dry);
    assert(rd.ok && rd.displaced_vol == 0 && rd.buoyant_force == 0);

    var bad = sim_buoyancy::BuoyancySpec { bottom_y: 0, height: 10, base_area: 4, water_y: 5, fluid_density: 0 };
    let e = sim_buoyancy::displaced_volume(bad);
    assert(!e.ok && e.rc == 2);
    assert(sim_buoyancy::buoyancy_diagnostic(e.rc) == "invalid_fluid_density");
    assert(sim_buoyancy::buoyancy_diagnostic(0) == "ok");
    assert(sim_buoyancy::buoyancy_diagnostic(1) == "invalid_body_geometry");
    assert(sim_buoyancy::buoyancy_diagnostic(2) == "invalid_fluid_density");
    assert(sim_buoyancy::buoyancy_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_buoyancy::BuoyancySpec { bottom_y: 0, height: 0, base_area: 4, water_y: 5, fluid_density: 1000 };
    let cov_r_1 = sim_buoyancy::displaced_volume(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
