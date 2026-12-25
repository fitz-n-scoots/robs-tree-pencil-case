
include <tree_helpers.scad>




cylinder_hight = 165;
cylinder_rad = 45/2;

union(){
    difference()    {
     
    translate([0,0,cylinder_hight/2])
    
    bark_cylinder(h = cylinder_hight,r = cylinder_rad, center = true);
        
    translate([0,0,55])
    cylinder(h = 110,r = cylinder_rad-2);
        
    }
}
    
    


difference(){

    translate([0,0,-5])
        rando_roots (num_roots = 5);
    
    translate([0,0,-20])
    cylinder(d=4300,h=20);

}

difference(){


    hull_sphere_snake([
        [-20,-5,130,7],
        [-40,0,140,6],
        [-80,6,150,6]]);  
    
    
    hull_sphere_snake([
        [-20,-5,130,5.5],
        [-40,0,140,4.5],
        [-80,6,150,4.5]]);

}
difference(){
    hull_sphere_snake([
        [7, -55, 86,6], 
        [10,-35,70,6],
        [2,-20,65,6]]);
    
    hull_sphere_snake([
        [7, -55, 86,4.5], 
        [10,-35,70,4.5],
        [2,-20,65,4.5]]);
}
    

hull_sphere_snake([
    [15, 15, 80, 7],
    [30, 20, 85, 6],
    [35, 40, 90, 6]
  ]);

hull_sphere_snake([
    [20, 0, 110, 7],
    [40, -20, 115, 5],
    [75, 0, 120, 3]
  ]);

hull_sphere_snake([
    [-20, 15, 110, 7],
    [-40, 20, 115,5 ],
    [-75, 0, 122, 3]
  ]);

translate([35, 40, 90]) rotate([0, 0, 45]) branch_key(offset_to_zero = false);




translate([7, -55, 86]) rotate([0, 0, -100]) branch_key(offset_to_zero = false);


translate([-80,6,150]) rotate([0, 0, 180]) branch_key(offset_to_zero = false);








