// Medication_Dispenser_Updated.scad (Complete version with larger retrieval holes)
// Changes: Flap openings extended in height for easier medicine retrieval and all original features restored

// --- USER VARIABLES (tweak these) -----------------
outer_len = 260;   // X (mm)
outer_wid = 125;   // Y (mm)
outer_hgt = 150;   // Z (mm)
wall_thickness = 3; // shell thickness

partition_thickness = 3; // central vertical partition
shelf_height = 55;       // height from bottom to horizontal separation plate
shelf_thickness = 4;
wiring_hole_dia = 6;     // hole for servo wires between compartments

// Servo (SG90) pocket layout
servo_w = 22; servo_h = 12; servo_len = 23;
servo_mount_depth = 18;
servo_offset_from_front = 18;
servo_spacing_from_center = 40;
screw_hole_dia = 2.2; screw_offset = 16;

// NodeMCU pad
esp_pad_x = 60; esp_pad_y = 30; esp_pad_z_offset = 6;
standoff_dia = 3.2; standoff_h = 3.5; standoff_positions = [[6,6],[54,6],[6,24],[54,24]];

// Flap openings (extended height)
flap_w = 60; flap_h = 45; flap_thickness = 3; flap_clearance = 1.2;
flap_axis_height = shelf_height - 2;

$fn = 64;

// --- Modules ---
module shell(){
    difference(){
        cube([outer_len, outer_wid, outer_hgt]);
        translate([wall_thickness, wall_thickness, wall_thickness])
            cube([outer_len-2*wall_thickness, outer_wid-2*wall_thickness, outer_hgt-wall_thickness]);
    }
}

module partition(){
    translate([outer_len/2 - partition_thickness/2, wall_thickness, wall_thickness])
        cube([partition_thickness, outer_wid-2*wall_thickness, shelf_height - wall_thickness]);
}

module shelf(){
    translate([wall_thickness, wall_thickness, shelf_height - shelf_thickness])
        cube([outer_len-2*wall_thickness, outer_wid-2*wall_thickness, shelf_thickness]);
    translate([outer_len/2, outer_wid/2, shelf_height - shelf_thickness/2])
        rotate([90,0,0]) cylinder(h = shelf_thickness+4, r = wiring_hole_dia/2, center=true);
}

module servo_pocket(x_sign=1){
    servo_x = outer_len/2 + x_sign*servo_spacing_from_center - servo_len/2;
    servo_y = outer_wid - wall_thickness - servo_offset_from_front - servo_w/2;
    servo_z = wall_thickness;
    translate([servo_x, servo_y, servo_z]) cube([servo_len, servo_w, servo_mount_depth]);
}

module esp_pad(){
    pad_x = wall_thickness + 8;
    pad_y = outer_wid/2 - esp_pad_y/2;
    translate([pad_x, pad_y, shelf_height + esp_pad_z_offset]){
        cube([esp_pad_x, esp_pad_y, 2]);
        for (pos = standoff_positions){
            translate([pos[0], pos[1], 2]) cylinder(h=standoff_h, r=standoff_dia/2);
        }
    }
}

module flap_cutout(x_sign=1){
    flap_center_x = outer_len/2 + x_sign*(outer_len/4);
    flap_z = flap_axis_height - flap_h/2;
    translate([flap_center_x - flap_w/2, 0, flap_z]) cube([flap_w, wall_thickness+1, flap_h]);
}

module flap(x_sign=1){
    flap_center_x = outer_len/2 + x_sign*(outer_len/4);
    translate([flap_center_x - flap_w/2, -flap_thickness - 0.5, flap_axis_height - flap_h/2])
        cube([flap_w, flap_thickness, flap_h]);
}

// --- Assembly ---
color([1,0.5,0])
difference(){
    shell();
    flap_cutout(1);
    flap_cutout(-1);
    servo_pocket(1);
    servo_pocket(-1);
}

color([0.95,0.6,0]) shelf();
color([0.95,0.6,0]) partition();
color([0.9,0.6,0.1]) esp_pad();

// Uncomment to preview flaps
// color([1,0.6,0.2]) flap(1);
// color([1,0.6,0.2]) flap(-1);
