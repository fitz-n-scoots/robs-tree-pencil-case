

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

module bark_cylinder(h, r) {

  difference() {
    cylinder(r = r, h = h, center = true, $fn = 128);
      // Start with 3 strips
    for(i = [0:1:2]) {
      // Start with 5 points per strip
      for(j = [0:1:3]) {
        hull() {
          rotate([0, 0, 15 * j - 30 + 120 * i]) translate([r, 0, 0.2 * j - 0.4]) sphere(r = bark_scrape_rad[j], $fn = 3);
          rotate([0, 0, 15 * (j+1) - 30 + 120 * i]) translate([r, 0, 0.2 * (j+1) - 0.4]) sphere(r = bark_scrape_rad[(j+1)], $fn = 3);
        }
      }
    }
  }
}

cylinder_hight = 195;
cylinder_rad = 45/2;
difference(){
union(){
difference()    {
 
translate([0,0,90])
bark_cylinder(h = cylinder_hight,r = cylinder_rad);
    
translate([0,0,120])
bark_cylinder(h = cylinder_hight-10,r = cylinder_rad-2);
    
}

scale([0.5, 0.5, 1.0]) {
    translate([40,25,0])
     hull_sphere_snake([[0,-10,0,10],[20,17,0,8.4],
      [4,125,1,6]]);
    
    translate([-90,100,0])
     hull_sphere_snake([[74,-63,0,10],[-20,-17,0,8.4],
      [-104,125,1,6]]);
    
    translate([0,-35,0])
    rotate([0,0,140])
     hull_sphere_snake([[0,10,0,10],[-20.76,103,0,8.4],
      [-40,115,0,6],[-12,145,0,6]]);
        
        
    translate([110,-80,0])
    rotate([180,180,0])    
     hull_sphere_snake([[74,-63,0,10],[-20,-17,0,8.4],
      [-104,125,1,6]]);
    }
}

translate([0,0,-20])
cylinder(d=1000,h=20);

}




scale([0.5, 0.5, 1.0]) {
    translate([40,25,130])
    rotate([0,15,0])
     hull_sphere_snake([[0,-10,0,10],[20,17,10,8.4],
      [4,125,15,6]]);
    
    translate([-90,100,130])
    rotate([0,17,0])
     hull_sphere_snake([[74,-63,0,10],[-20,-17,0,8.4],
      [-54,55,1,6]]);
    
    translate([0,-35,130])
    rotate([0,15,140])
     hull_sphere_snake([[0,10,0,10],[-20.76,103,0,8.4],
      [-40,115,0,6],[-12,145,15,6]]);
        
        
    translate([110,-70,130])
    rotate([180,165,0])    
     hull_sphere_snake([[74,-63,0,10],[-20,-17,0,8.4],
      [-104,55,1,6]]);
}