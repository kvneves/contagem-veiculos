// Maquete v8: Poste Circular + Prolongação 200mm + Telhado + Rasgos BAP 4 Frontais c/ Reforço
$fn = 48;

// --- Cotas principais (mm) ---
pole_d = 260;               // Diâmetro de referência do poste circular de concreto (~1/3 de 9m)
bat_w = 151;                // Comprimento da bateria (ex.: 12V 9Ah)
bat_d = 65;                 // Largura/espessura da bateria
bat_h = 100;                // Altura da bateria
wall = 5.0;                 // Espessura estrutural (PETG ou ASA)
back_thick = 16;            // Espessura da sela traseira
base_h = bat_h + 16;        // 116 mm (seção da bateria)
cam_ext_h = 200;            // 200 mm (prolongação vertical da câmera)
total_h = base_h + cam_ext_h;

// --- Cinta BAP 4 (30 mm de largura) ---
strap_h = 32;               // Folga vertical para a cinta
strap_t = 4.0;              // Folga de espessura
skirt_h = 33;               // Berço inferior (~1/3 da bateria; 2/3 livres p/ calor)

show_dims = true;           // Mude para false antes de exportar o STL final

// Zonas verticais das 3 cintas: inferior, intermediária e superior (na prolongação)
strap_zs = [12, base_h - 16, base_h + 110];

module curved_back_wall() {
    difference() {
        translate([-back_thick, 0, 0])
            cube([back_thick + wall, bat_w + 2*wall, total_h]);

        // Recorte cilíndrico para assento no poste circular
        translate([-pole_d/2, (bat_w + 2*wall)/2, -1])
            cylinder(h = total_h + 4, d = pole_d);

        // Rasgos traseiros das 3 cintas
        for (z_pos = strap_zs) {
            translate([-back_thick + 4, -1, z_pos])
                cube([strap_t + 4, bat_w + 2*wall + 2, strap_h]);
        }
    }
}

module battery_cradle_with_front_channels() {
    difference() {
        union() {
            // Base com furos de drenagem
            difference() {
                translate([wall - 1, 0, 0])
                    cube([bat_d + 2*wall, bat_w + 2*wall, wall]);
                for (y = [25 : 35 : bat_w]) {
                    translate([wall + bat_d/2, y + wall, -1])
                        cylinder(h = wall + 2, d = 10);
                }
            }
            // Laterais e batente frontal baixo (1/3 da bateria)
            translate([wall - 1, 0, 0]) cube([bat_d + 2*wall, wall, skirt_h]);
            translate([wall - 1, bat_w + wall, 0]) cube([bat_d + 2*wall, wall, skirt_h]);
            translate([wall + bat_d + wall - 1, 0, 0]) cube([wall, bat_w + 2*wall, skirt_h + 8]);

            // Abas laterais de reforço para ancorar a cinta na face frontal (mantendo ponte central)
            for (z_pos = [strap_zs[0], strap_zs[1]]) {
                // Aba esquerda
                translate([wall + bat_d + wall - 1, 0, z_pos - 4])
                    cube([wall + 4, 24, strap_h + 8]);
                // Aba direita
                translate([wall + bat_d + wall - 1, bat_w + 2*wall - 24, z_pos - 4])
                    cube([wall + 4, 24, strap_h + 8]);
            }
        }

        // Recortes frontais nas abas para passagem da cinta (deixando o centro intacto)
        for (z_pos = [strap_zs[0], strap_zs[1]]) {
            translate([wall + bat_d + wall - 2, -1, z_pos])
                cube([wall + 8, 22, strap_h]);
            translate([wall + bat_d + wall - 2, bat_w + 2*wall - 21, z_pos])
                cube([wall + 8, 22, strap_h]);
        }
    }
}

module extension_front_reinforcement() {
    // Costelas laterais na prolongação de 200 mm para o rasgo superior avançar com rigidez
    z_top = strap_zs[2];
    for (y_pos = [0, bat_w + 2*wall - wall]) {
        translate([wall - 1, y_pos, base_h])
            cube([wall + 6, wall, cam_ext_h]);
    }
    // Travessa de reforço logo abaixo do rasgo superior
    translate([wall - 1, 0, z_top - 8])
        cube([wall + 6, bat_w + 2*wall, 8]);
    // Travessa de reforço logo acima do rasgo superior
    translate([wall - 1, 0, z_top + strap_h])
        cube([wall + 6, bat_w + 2*wall, 8]);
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
    curved_back_wall();
    battery_cradle_with_front_channels();
    extension_front_reinforcement();
    rj45_pocket();
    rain_hood();

    if (show_dims) {
        dim_label("EXT 200mm", [wall + bat_d + 14, 10, base_h + 85], [0, -90, 0]);
        dim_label("BAT 151x65x100", [wall, -18, 12], [0, 0, 0]);
        dim_label("BAP 4 32mm", [-back_thick - 8, -18, strap_zs[1]], [0, 0, 0]);
        dim_label("TELHADO 55mm", [wall + 10, -18, total_h + 46], [0, 0, 0]);
    }
}