import std;
import sim_buoyancy from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let wys:  i64[3] = [-5, 5, 20];
    let dens: i64[2] = [0, 1000];
    for wi in 0..3 {
        for di in 0..2 {
            let wy = wys[wi];
            let dn = dens[di];
            var b = sim_buoyancy::BuoyancySpec { bottom_y: 0, height: 10, base_area: 4, water_y: wy, fluid_density: dn };
            let res = sim_buoyancy::displaced_volume(b);
            let exp = dn > 0;
            let exp_sh = if wy <= 0 { 0 } else if wy >= 10 { 10 } else { wy };
            let post = if exp {
                res.rc == 0 && res.displaced_vol == exp_sh * 4 && res.buoyant_force == exp_sh * 4 * dn
            } else {
                res.rc > 0 && res.displaced_vol == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
