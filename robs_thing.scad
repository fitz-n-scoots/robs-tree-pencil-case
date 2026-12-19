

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

difference(){
union(){
translate([0,0,65])
bark_cylinder(130, 50);

translate([50,25,0])
 hull_sphere_snake([[0,-10,0,10],[20,17,0,8.4],
  [4,125,1,6]]);

translate([-90,100,0])
 hull_sphere_snake([[74,-63,0,10],[20,17,0,8.4],
  [4,125,1,6]]);

translate([0,-45,0])
rotate([0,0,140])
 hull_sphere_snake([[0,10,0,10],[-20.76,103,0,8.4],
  [4,125,0,6],[4,105,0,6]]);
}

translate([0,0,-20])
cylinder(d=1000,h=20);

}