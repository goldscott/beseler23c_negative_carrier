//translate([0,-6.2,0])
//import("c:/Users/slarson/Downloads/Beseler 6x9 Negative Carrier Bottom.STL");

diameter = 80;
thickness = 2.2;
opening_width = 82;
opening_height = 55;

open_width67 = 68;
block_width = (opening_width-open_width67)/2;

//translate([80,0,80])
//cube([open_width67-1, 2.2, 55],center=true);

//left side block
translate([diameter+opening_width/2-block_width/2,-thickness/2,diameter])
cube([block_width, thickness, opening_height],center=true);


//right side block
translate([diameter-opening_width/2+block_width/2,-thickness/2,diameter])
cube([block_width, thickness, opening_height],center=true);

$fn=16;
//holes
hole_r = 2.5;
hole_width = 67;
difference()
{
translate([0,-6.2,0])
import("c:/Users/slarson/Downloads/Beseler 6x9 Negative Carrier Bottom.STL");    
    
translate([diameter+open_width67/2,.1,diameter+hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness*2, r=hole_r);

translate([diameter-open_width67/2,.1,diameter+hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness*2, r=hole_r);

translate([diameter+open_width67/2,.1,diameter-hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness*2, r=hole_r);

translate([diameter-open_width67/2,.1,diameter-hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness*2, r=hole_r);
}

//fill old holes
{
translate([diameter+opening_width/2,0,diameter+hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness, r=hole_r+1);

translate([diameter-opening_width/2,0,diameter+hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness, r=hole_r+1);

translate([diameter+opening_width/2,0,diameter-hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness, r=hole_r+1);

translate([diameter-opening_width/2,0,diameter-hole_width/2])
    rotate([90,0,0])
    cylinder(h=thickness, r=hole_r+1);
}