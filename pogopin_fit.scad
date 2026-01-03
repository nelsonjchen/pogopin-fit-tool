// Pogo Pin Fit Test Block
// Usage: Print and test fits for P50B pogo pins (approx 0.65mm barrel)
// or receptacles (approx 0.86mm).

thickness = 7;
// Range of diameters to test (in mm).
// P50B barrel is approx 0.65mm. Receptacle is approx 0.86mm.
// We test from 0.5 to 1.2 to cover tight fits and loose fits.
start_d = 0.5;
end_d = 1.2;
step = 0.1;

font_size = 4;
hole_spacing = 10;
margin = 5;

// Calculate number of holes (add epsilon to handle float precision)
num_holes = floor((end_d - start_d + 0.0001) / step) + 1;
block_length = (num_holes * hole_spacing) + margin;
block_width = 15;

difference() {
  // Main block
  translate([0, 0, 0])
    cube([block_length, block_width, thickness]);

  // Holes and Text
  for (i = [0:num_holes - 1]) {
    // Calculate current diameter
    d = start_d + (i * step);
    x_pos = (i * hole_spacing) + (hole_spacing / 2);
    y_pos = block_width / 2;

    // The hole
    translate([x_pos, y_pos, -1])
      cylinder(h=thickness + 2, d=d, $fn=50);

    // The text (debossed)
    // Positioned near the hole
    translate([x_pos, 2, thickness - 0.6])
      linear_extrude(1)
        text(str(d), size=3, valign="bottom", halign="center");
  }

  // Direction/Label text
  translate([margin / 2, block_width - 4, thickness - 0.6])
    linear_extrude(1)
      text("DIA (mm)", size=3, halign="left");
}
