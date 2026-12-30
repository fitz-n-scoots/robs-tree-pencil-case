include <tree_helpers.scad>


module example_tree_1() {
  translate([0, 0, 50])
    bark_cylinder(r = 22.5, h = 100, $fn = 32);

  difference() {
    translate([0, 0, -8]) rando_roots(num_roots = 3);
    translate([0, 0, -20]) cylinder(r = 1000, h = 40, center = true);
  }

  hull_sphere_snake([
    [0, 0, 80, 10],
    [30, 20, 85, 8],
    [35, 40, 90, 6]
  ]);

  translate([35, 40, 90]) rotate([0, 0, 45]) branch_key(offset_to_zero = false);
}


example_tree_1();
