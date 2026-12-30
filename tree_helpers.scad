
SMALL_VAL = 0.001;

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






module keyed_branch(offset_to_zero = true) {
  branch_rad = 6;
  branch_length = 20;
  branch_angle = 15;
  sock_length = 17.75;
  sock_taper_dist = 1;
  sock_taper = 1;
  sock_rad = 3.125;
  key_sock_height = 1.75;
  key_sock_rad = 0.75;
  key_sock_taper = 0.5;

  maybe_offset_to_zero = offset_to_zero ? cos(branch_angle) * branch_rad : 0;
  
  translate([0, 0, cos(branch_angle) * branch_rad]) rotate([0, 90 - branch_angle, 0]) {

    difference() {
      // Base branch
      translate([0, 0, branch_length/2])
        cylinder(h = branch_length, r = branch_rad, center = true, $fn = 64);

      union() {

        // Socket
        translate([0, 0, sock_length/2])
          cylinder(h = sock_length, r = sock_rad, center = true, $fn = 64);

        // Key socket
        hull() {
          translate([0, 0, sock_length/2])
            cylinder(h = sock_length, r = key_sock_rad, center = true, $fn = 64);
          translate([key_sock_rad - key_sock_height - sock_rad, 0, sock_length/2])
            cylinder(h = sock_length, r = key_sock_rad, center = true, $fn = 64);
        }

        // Key socket taper
        hull() {
          translate([0, 0, key_sock_taper/2])
            cylinder(h = key_sock_taper, r = key_sock_rad, center = true, $fn = 64);
          translate([key_sock_rad - key_sock_height - sock_rad, 0, key_sock_taper/2])
            cylinder(h = key_sock_taper, r = key_sock_rad, center = true, $fn = 64);
          translate([0, 0, 0])
            cylinder(h = SMALL_VAL, r = key_sock_rad + key_sock_taper, center = true, $fn = 64);
          translate([key_sock_rad - key_sock_height - sock_rad, 0, 0])
            cylinder(h = SMALL_VAL, r = key_sock_rad + key_sock_taper, center = true, $fn = 64);
        }
      }
    }
  }
}

module branch_key(
  clip_angle = 0,
  clip_dist = 0,
  offset_to_zero = true) {
    
  branch_rad = 6;
  branch_length = 10;
  branch_angle = 15;
  rod_length = 17.5;
  rod_taper_dist = 2.5;
  rod_taper = 1;
  straight_rod_length = rod_length - rod_taper_dist;
  rod_rad = 3;
  key_height = 1.5;
  key_rad = 0.625;
  key_length = 12.5;
  key_taper = 1;
  key_taper_length = key_length + key_taper;
  
  clip_z = branch_rad - rod_rad + clip_dist;
  maybe_offset_to_zero = offset_to_zero ? cos(branch_angle) * branch_rad : 0;

  translate([0, 0, maybe_offset_to_zero]) rotate([0, 90 - branch_angle, 0]) {
    union(){
        
      // Base branch
      translate([0, 0, branch_length/2])
        cylinder(h = branch_length, r = branch_rad, center = true, $fn = 64);
          
      // Rod
      difference() {
        hull() {
          translate([0, 0, branch_length + straight_rod_length/2])
            cylinder(h = straight_rod_length, r = rod_rad, center = true, $fn = 64);
          translate([0, 0, branch_length + rod_length/2])
            cylinder(h = rod_length, r = rod_rad - rod_taper, center = true, $fn = 64);
        }
        // translate([branch_length + rod_length/2,0,clip_z/2]) {
        translate([branch_rad - clip_z/2, 0, branch_length + rod_length/2]) {
            // rotate([-clip_angle,0,0])
            rotate([0, 0, -clip_angle])
              // cube([rod_length,branch_rad*2, clip_z], center = true);
              cube([clip_z, branch_rad*2, rod_length], center = true);
              
            rotate([0, 0, clip_angle])
              cube([clip_z, branch_rad*2, rod_length], center = true);
        }
      }
        
      // Rod key
      hull() {
        translate([0, 0, branch_length + key_length/2])
          cylinder(h = key_length, r = key_rad, center = true, $fn = 64);
        translate([key_rad - key_height - rod_rad, 0, branch_length + key_length/2])
          cylinder(h = key_length, r = key_rad, center = true, $fn = 64);
        translate([0, 0, branch_length + key_taper_length/2])
          cylinder(h = key_taper_length, r = SMALL_VAL, center = true, $fn = 64);
        translate([key_rad - key_height - rod_rad, 0, branch_length + key_taper_length/2])
          cylinder(h = key_taper_length, r = SMALL_VAL, center = true, $fn = 64);
      }
    }
  }
}

// translate([2.5, 0, 1]) cube([15, 15, 2], center = true);
// branch_key();

// translate([7.5 + sin(15) * 6, 20, 1]) cube([15, 15, 2], center = true);
// translate([0, 20, 0]) keyed_branch();



// Based on 1/X - this function has the root starting higher on the tree
function rando_root_tree_connect_height(
  start_height = 30,
  min_height = 3,
  falloff = 1,
  X = 0
  ) = (start_height - min_height)/(falloff * X + 1) + min_height;
function rando_root_base_height() = 0;
function rando_root_blended_height() = 0;

function rand_to_abs_1() = 0.02 * rands(0,100,1)[0] - 1;
function rand_to_abs_v(v) = v * rand_to_abs_1();
function irand_to_abs_v(v) = rands(v * -1,v,1)[0];

module rando_root(
  start_dist = 30,
  number_of_nodes = 8,
  // We bring the first N nodes closer to create nicer falloff
  squish_nodes = 1,
  branch_length = 90,
  branch_start_radius = 14,
  branch_end_radius = 3,
  l_noise = 2.5,
  x_noise = 5,
  z_noise = 2.5,
  rr_falloff = 2
  ) {

  n_max = number_of_nodes - 1;
  dist_per_node = branch_length / number_of_nodes;
  radius_diff_per_node = (branch_start_radius - branch_end_radius) / number_of_nodes;
    
  xyzr_points = [ for (n = [0:n_max])
        [
          n < squish_nodes ?
          start_dist + dist_per_node * n/2 + rand_to_abs_v(l_noise) :
          start_dist + dist_per_node * n + rand_to_abs_v(l_noise),
          rand_to_abs_v(x_noise),
          n < squish_nodes ?
          rand_to_abs_v(z_noise) + rando_root_tree_connect_height(
              X = n,
              falloff = rr_falloff
            ) * 1 - (n / (n_max)) :
          rand_to_abs_v(z_noise) + rando_root_tree_connect_height(
              X = n/2,
              falloff = rr_falloff
            ) * 1 - (n / (n_max)),
          branch_start_radius - radius_diff_per_node * n
        ]
  ];
  
  hull_sphere_snake(xyzr_points);
}

module rando_roots(
  num_roots = 6,
  angle_drift_factor = 3
  ) {

  max_n = num_roots - 1;
  avg_angle_per_root = 360/num_roots;
  angle_drift = avg_angle_per_root/angle_drift_factor;
  
  for (n = [0:max_n])
    rotate([0, 0, n * avg_angle_per_root + rand_to_abs_1() * angle_drift])
      rando_root(
        start_dist = 16 + rand_to_abs_v(4),
        number_of_nodes = 8 + irand_to_abs_v(3),
        // We bring the first N nodes closer to create nicer falloff
        squish_nodes = 2 + irand_to_abs_v(1),
        branch_length = 90 + rand_to_abs_v(40),
        branch_start_radius = 8 + rand_to_abs_v(3),
        branch_end_radius = 3,
        l_noise = 2.5,
        x_noise = 5,
        z_noise = 2.5,
        rr_falloff = 2 +  + rand_to_abs_v(1)
      );
}


module bark_cylinder(
  h, r, center = true,
  scrapes_per_mm_height = 0.3
  ) {
  
  total_scrapes = ceil(h * scrapes_per_mm_height);
  max_i = total_scrapes - 1;
      
  bark_scrape_rad = [0.025, 0.1, 0.125, 0.1, 0.025];
  bark_scrape_scale = 10;
  bsr = [ for(i = [0:len(bark_scrape_rad)-1]) bark_scrape_rad[i] * bark_scrape_scale ];
      
  max_angle_drift = 105;
  def_angle_span = 15;
  max_angle_span_drift = 6;
  size_drift_fraction = 0.3;

  difference() {
    cylinder(r = r, h = h, center = center);
    
    for(i = [0:max_i]) {
        
      angle_drift = rand_to_abs_v(max_angle_drift);
      angle_span = def_angle_span + rand_to_abs_v(max_angle_span_drift);
      rad_scale = 1 + rand_to_abs_v(size_drift_fraction);
        
      // Start with 5 points per strip
      for(j = [0:1:3]) {
        hull() {
          rotate([0, 0, 15 * j - 30 + 120 * i + angle_drift])
            translate([r, 0, 0.2 * j - 0.4 + (i/max_i - 0.5) * h]) 
              sphere(r = bsr[j] * rad_scale, $fn = 3);
          rotate([0, 0, 15 * (j+1) - 30 + 120 * i + angle_drift]) 
            translate([r, 0, 0.2 * (j+1) - 0.4 + (i/max_i - 0.5) * h]) 
              sphere(r = bsr[(j+1)] * rad_scale, $fn = 3);
        }
      }
    }
  }
}



// translate([0, 0, 50])
//  bark_cylinder(r = 22.5, h = 100, $fn = 32);
  // cylinder(r = 22.5, h = 100, $fn = 64, center = true);

// rando_roots();

// for (i = [0:1:10])
//  translate([i, 0, rando_root_tree_connect_height(X = i)])
//    sphere(r = 0.5, $fn = 32);