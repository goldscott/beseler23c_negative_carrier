include <Chamfers-for-OpenSCAD/Chamfer.scad>;

diameter = 80;
thickness = 2.2;
opening_width = 82;
opening_height = 55;

open_width67 = 68;
block_width = (opening_width-open_width67)/2;

hole_width = 67;
nubbin_height = 2+thickness;
nubbin_r = 1.75;
chamf=.7;

difference()
{
    
union(){
import("c:/Users/slarson/Downloads/Beseler 6x9 Negative Carrier Top.STL");

//translate([80,0,80])
//cube([open_width67-1, 2.2, 55],center=true);

//left side block
translate([diameter+opening_width/2-block_width/2,thickness/2,diameter])
cube([block_width, thickness, opening_height],center=true);


//right side block
translate([diameter-opening_width/2+block_width/2,thickness/2,diameter])
cube([block_width, thickness, opening_height],center=true);


//nubbins
$fn=32;


translate([diameter+open_width67/2,0,diameter+hole_width/2])
    rotate([90,0,180])
chamferCylinder(h=nubbin_height, r=nubbin_r, ch=chamf);

translate([diameter+open_width67/2,0,diameter-hole_width/2])
    rotate([90,0,180])
chamferCylinder(h=nubbin_height, r=nubbin_r, ch=chamf);

translate([diameter-open_width67/2,0,diameter+hole_width/2])
    rotate([90,0,180])
chamferCylinder(h=nubbin_height, r=nubbin_r, ch=chamf);

translate([diameter-open_width67/2,0,diameter-hole_width/2])
    rotate([90,0,180])
chamferCylinder(h=nubbin_height, r=nubbin_r, ch=chamf);
}

//remove old nubbins

{
translate([diameter+opening_width/2,thickness,diameter+hole_width/2])
    rotate([90,0,180])
    cylinder(h=thickness, r=nubbin_r+1);

translate([diameter-opening_width/2,thickness,diameter+hole_width/2])
    rotate([90,0,180])
    cylinder(h=thickness, r=nubbin_r+1);

translate([diameter+opening_width/2,thickness,diameter-hole_width/2])
    rotate([90,0,180])
    cylinder(h=thickness, r=nubbin_r+1);

translate([diameter-opening_width/2,thickness,diameter-hole_width/2])
    rotate([90,0,180])
    cylinder(h=thickness, r=nubbin_r+1);
}
}