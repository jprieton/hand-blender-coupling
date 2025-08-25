
// Mixer Coupling OpenSCAD Model
// Author: Javier Prieto
// Description: Parametric model for a mixer coupling with internal and external cylinders and locking features.

// External diameter of coupling (mm)
$external_diameter=6;
// Internal diameter of coupling (mm)
$internal_diameter=3.9; //355
// Height of coupling (mm)
$h=18.5; //10
// Number of fragments for smoothness
$fn=100;

// Main difference: external coupling minus internal cylinder
difference() {
    // External geometry of the coupling
    external_coupling();

    // Internal cylinder (subtracted for fitting)
    translate([0,0,-1])
    cylinder(h=$h-5,d1=$internal_diameter+.15, d2=$internal_diameter);
}

// Module: external_coupling
// Creates the external geometry and locking features of the coupling
module external_coupling() {
    // Main external cylinder (slightly tapered)
    cylinder(h=$h,d1=$external_diameter+.2,d2=$external_diameter);

    // Top flange for locking
    cylinder(h=1.5,d=$external_diameter+2);
    translate([0,0,1.5])
    cylinder(h=.8,d1=$external_diameter+2, d2=$external_diameter);
    
    // Bottom lip for seating
    translate([0,0,$h])
    cylinder(h=1,d1=$external_diameter-0.75,d2=$external_diameter-1.25);

    // Calculate angle for locking cubes
    $c1 = 90-atan($h/0.3); // Locking cube tilt angle
    $cw = .75; // Locking cube width

    // Add four locking cubes at specified angles
    for (i  = [45, 135, -45, -135]) {
        rotate([-$c1,0,i])
        translate([($cw/-2),($external_diameter/-2)-1,0])
        cube([$cw,3,$h+.5]);
    }
}
// End of mixer_coupling.scad