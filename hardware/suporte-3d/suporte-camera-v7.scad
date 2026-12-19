// Maquete v7: Poste circular + Prolongação 200mm + 3 rasgos BAP 4 + Telhado + Cotas
$fn = 48;

// --- Cotas principais (mm) ---
pole_d = 260;
bat_w = 151;
bat_d = 65;
bat_h = 100;
wall = 5.0;
back_thick = 16;
base_h = bat_h + 16;        // 116 mm
cam_ext_h = 200;            // 200 mm (prolongação)
total_h = base_h + cam_ext_h;
strap_h = 32;
strap_t = 4.0;
skirt_h = 33;

show_dims = true;           // Mude para false antes de gerar o STL da peça

module curved_back_wall() {
    difference() {
        translate([-back_thick, 0, 0])
            cube([back_thick + wall, bat_w + 2*wall, total_h]);
        translate([-pole_d/2, (bat_w + 2*wall)/2, -1])
            cylinder(h = total_h + 4, d = pole_d);
        for (z_pos = [12, base_h - 16, base_h + 110]) {
            translate([-back_thick + 5, -1, z_pos])
                cube([strap_t, bat_w + 2*wall + 2, strap_h]);
        }
    }
}

module battery_cradle() {
    difference() {
        translate([wall - 1, 0, 0])
            cube([bat_d + 2*wall, bat_w + 2*wall, wall]);
        for (y = [25 : 35 : bat_w]) {
            translate([wall + bat_d/2, y + wall, -1])
                cylinder(h = wall + 2, d = 10);
        }
    }
    translate([wall - 1, 0, 0]) cube([bat_d + 2*wall, wall, skirt_h]);
    translate([wall - 1, bat_w + wall, 0]) cube([bat_d + 2*wall, wall, skirt_h]);
    translate([wall + bat_d + wall - 1, 0, 0]) cube([wall, bat_w + 2*wall, skirt_h + 8]);
}

module rj45_pocket() {
    difference() {
        translate([wall - 1, 14, base_h + 8])
            cube([26, 44, 34]);
        translate([wall + 3, 18, base_h + 7])
            cube([18, 36, 31]);
    }
}

module rain_hood() {
    // [F] Telhado inclinado acima da área da câmera
    hood_len = 55;
    hood_w = bat_w + 2*wall;
    translate([wall - 1, 0, total_h + 38])
        rotate([0, 10, 0])
            cube([hood_len, hood_w, 4]);
    // Costelas laterais de apoio do telhado
    for (y_pos = [0, hood_w - 4]) {
        translate([wall - 1, y_pos, total_h])
            cube([4, 4, 40]);
    }
}

module dim_label(txt, pos, rot = [0, 0, 0]) {
    translate(pos)
        rotate(rot)
            color("DodgerBlue")
                linear_extrude(height = 1.5)
                    text(txt, size = 10, font = "Liberation Sans:style=Bold");
}

union() {
    curved_back_wall();
    battery_cradle();
    rj45_pocket();
    rain_hood();

    if (show_dims) {
        dim_label("EXT 200mm", [wall + bat_d + 14, 10, base_h + 85], [0, -90, 0]);
        dim_label("BAT 151x65x100", [wall, -18, 12], [0, 0, 0]);
        dim_label("TELHADO 55mm", [wall + 10, -18, total_h + 46], [0, 0, 0]);
    }
}