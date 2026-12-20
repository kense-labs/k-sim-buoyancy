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
    print("E2E OK");
}
