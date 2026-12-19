// Maquete v9: Parede do fundo contínua entre poste e fitas BAP 4 (encostadas na frente)
$fn = 48;

pole_d = 260;               // Referência do poste circular (~1/3 de 9m)
bat_w = 151;
bat_d = 65;
bat_h = 100;
wall = 5.0;
back_thick = 16;            // Parede traseira maciça (sem rasgos passantes p/ o poste)
base_h = bat_h + 16;        // 116 mm
cam_ext_h = 200;            // Prolongação vertical da câmera
total_h = base_h + cam_ext_h;

strap_h = 32;               // Altura da fita BAP 4 (30 mm + folga)
strap_t = 4.0;              // Folga de espessura da fita na frente
skirt_h = 33;               // Berço 1/3 da bateria (2/3 livres p/ calor)
strap_zs = [12, base_h - 16, base_h + 110];

show_dims = true;           // Mude para false antes de gerar o STL

module solid_curved_back() {
    // Parede do fundo contínua: fica SEMPRE entre o poste e as fitas
    difference() {
        translate([-back_thick, 0, 0])
            cube([back_thick + wall, bat_w + 2*wall, total_h]);
        translate([-pole_d/2, (bat_w + 2*wall)/2, -1])
            cylinder(h = total_h + 4, d = pole_d);
    }
}

module front_strap_guides_extension() {
    // Guias/batentes na face frontal da prolongação (200 mm) para manter a fita encostada
    z_top = strap_zs[2];
    for (z_pos = [z_top - 4, z_top + strap_h]) {
        translate([wall - 1, 0, z_pos])
            cube([4, bat_w + 2*wall, 4]);
    }
}

module battery_cradle_with_side_ears() {
    // Base com drenos
    difference() {
        translate([wall - 1, 0, 0])
            cube([bat_d + 2*wall, bat_w + 2*wall, wall]);
        for (y = [25 : 35 : bat_w]) {
            translate([wall + bat_d/2, y + wall, -1])
                cylinder(h = wall + 2, d = 10);
        }
    }
    // Contenção do 1/3 inferior (sem travar a frente inteira contra a fita)
    translate([wall - 1, 0, 0]) cube([bat_d + 2*wall, wall, skirt_h]);
    translate([wall - 1, bat_w + wall, 0]) cube([bat_d + 2*wall, wall, skirt_h]);

    // Orelhas laterais para as fitas inferior e intermediária encostarem na frente da parede
    for (z_pos = [strap_zs[0], strap_zs[1]]) {
        for (y_ear = [-10, bat_w + 2*wall]) {
            translate([wall - 1, y_ear, z_pos - 4])
                cube([10, 10, strap_h + 8]);
        }
    }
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
    hood_len = 55;
    hood_w = bat_w + 2*wall;
    translate([wall - 1, 0, total_h + 38])
        rotate([0, 10, 0])
            cube([hood_len, hood_w, 4]);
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
    solid_curved_back();
    front_strap_guides_extension();
    battery_cradle_with_side_ears();
    rj45_pocket();
    rain_hood();

    if (show_dims) {
        dim_label("EXT 200mm", [wall + bat_d + 14, 10, base_h + 85], [0, -90, 0]);
        dim_label("BAT 151x65x100", [wall, -18, 12], [0, 0, 0]);
        dim_label("BAP 4 FRENTE", [wall + 4, -18, strap_zs[2]], [0, 0, 0]);
        dim_label("TELHADO 55mm", [wall + 10, -18, total_h + 46], [0, 0, 0]);
    }
}