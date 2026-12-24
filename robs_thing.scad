
include <tree_helpers.scad>


module hull_sphere_snake(snake_xyzr_list) {
  echo(snake_xyzr_list);
  for(i = [0:1:len(snake_xyzr_list)-2]) {
    x1 = snake_xyzr_list[i][0];
    x2 = snake_xyzr_list[i+1][0];
    y1 = snake_xyzr_list[i][1];
    y2 = snake_xyzr_list[i+1][1];
    z1 = snake_xyzr_list[i][2];
    z2 = snake_xyzr_list[i+1][2];
    r1 = snake_xyzr_list[i][3];
    r2 = snake_xyzr_list[i+1][3];
    hull() {
      translate([x1, y1, z1]) sphere(r = r1, $fn = 32);
      translate([x2, y2, z2]) sphere(r = r2, $fn = 32);
    }
  }
}

/*
hull_sphere_snake([
  [0,0,0.2,0.3],
  [2,1,0.2,0.2],
  [4,1.25,0.1,0.1]
]);
*/

bark_scrape_rad = [0.025, 0.1, 0.125, 0.1, 0.025];


cylinder_hight = 165;
cylinder_rad = 45/2;

union(){
    difference()    {
     
    translate([0,0,cylinder_hight/2])
    
    cylinder(h = cylinder_hight,r = cylinder_rad, center = true);
        
    translate([0,0,90])
    cylinder(h = cylinder_hight-10,r = cylinder_rad-2);
        
    }
}
    
    


difference(){

    translate([0,0,-5])
        rando_roots (num_roots = 5);
    
    translate([0,0,-20])
    cylinder(d=4300,h=20);
}

    hull_sphere_snake([
    [-20,-5,130,6],
    [-40,0,140,6],
    [-80,6,150,6]]);

    hull_sphere_snake([
    [7, -85, 86,6], 
    [10,-35,70,6],
    [2,-20,65,6]]);
    
hull_sphere_snake([
    [0, 0, 80, 7],
    [30, 20, 85, 6],
    [35, 40, 90, 6]
  ]);

hull_sphere_snake([
    [20, 0, 110, 7],
    [40, -20, 115, 6],
    [75, 0, 120, 6]
  ]);

hull_sphere_snake([
    [-20, 15, 110, 7],
    [-40, 20, 115, 6],
    [-75, 0, 122, 6]
  ]);

translate([35, 40, 90]) rotate([0, 0, 45]) branch_key(offset_to_zero = false);




translate([7, -85, 86]) rotate([0, 0, -100]) branch_key(offset_to_zero = false);


translate([-80,6,150]) rotate([0, -150, 0]) branch_key(offset_to_zero = false);








