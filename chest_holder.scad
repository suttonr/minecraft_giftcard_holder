// Minecraft chest gift card holder
// Card: CR80, 85.6 x 54.0 x 0.76 mm.
//
// 4 unique parts. Print each part in 1 color:
//   body        x1  (frame color)
//   lid         x1  (frame color)
//   panel_long  x6  (panel color) - front and back faces
//   panel_short x6  (panel color) - left and right faces
// All panels have the same height, so the body and the lid use
// the same 2 panel types.
//
// Export (see README.md for all commands):
//   openscad -D 'part="body"' -o stl/chest_body.stl chest_holder.scad

/* [Part] */
part = "assembled"; // [body, lid, panel_long, panel_short, panels, both, assembled]

/* [Card] */
card_w   = 85.6;
card_h   = 54.0;
card_gap = 1.7;   // clearance on each side of the card

/* [Box] */
wall        = 3.0;   // side wall thickness
floor_t     = 4.0;   // body floor thickness
body_h      = 20.0;  // body outer height
lid_h       = 10.0;  // lid outer height
lid_top_t   = 3.0;   // lid top thickness
lip_t       = 1.6;   // lid lip thickness
lip_h       = 5.0;   // lid lip depth into body
fit_gap     = 0.5;   // lip to body and latch to lid clearance on each side

/* [Inset panels] */
panel_h     = 6.0;   // recess height (same on body and lid)
panel_t     = 1.2;   // recess depth = panel thickness (flush fit)
inlay_gap   = 0.5;   // panel to recess clearance on each edge
side_frame  = 3.0;   // frame width at the vertical corners
mid_bar     = 3.0;   // body bar between the 2 stacked panels
panel_chamfer = 0.3; // chamfer on the panel back edges (lead-in)
plank_pitch = 3.0;   // plank groove spacing on the panels
groove_w    = 0.8;   // plank groove width
groove_d    = 0.4;   // plank groove depth

/* [Creeper face] */
face_pixel  = 5.0;   // creeper face pixel size
face_depth  = 0.8;   // creeper face engrave depth

/* [Latch (on the body)] */
latch_w     = 12.0;
latch_t     = 3.0;
latch_over  = 6.0;   // latch height above the body top edge

/* [Finger pocket] */
pocket_w    = 40.0;  // pocket width along the front wall
pocket_l    = 14.0;  // pocket reach into the cavity
pocket_d    = 2.6;

// Derived values
in_w  = card_w + 2 * card_gap;
in_d  = card_h + 2 * card_gap;
out_w = in_w + 2 * wall;
out_d = in_d + 2 * wall;
body_band = (body_h - 2 * panel_h - mid_bar) / 2; // top and bottom bands
lid_band  = (lid_h - panel_h) / 2;
body_panel_z = [body_band, body_band + panel_h + mid_bar];
lid_panel_z  = [lid_band];
long_len  = out_w - 2 * side_frame;  // recess length, front and back
short_len = out_d - 2 * side_frame;  // recess length, left and right
eps   = 0.01;

assert(body_band >= 1.5, "body_h is too small for 2 panels");
assert(lid_band  >= 1.5, "lid_h is too small for 1 panel");
assert(panel_t <= wall - 1.2, "panel_t is too deep for the wall");

$fn = 48;

// Creeper face, 8 x 8 pixels, row 0 is the top row. 1 = engrave.
creeper = [
  [0,0,0,0,0,0,0,0],
  [0,1,1,0,0,1,1,0],
  [0,1,1,0,0,1,1,0],
  [0,0,0,1,1,0,0,0],
  [0,0,1,1,1,1,0,0],
  [0,0,1,1,1,1,0,0],
  [0,0,1,0,0,1,0,0],
  [0,0,0,0,0,0,0,0]
];

// ---------- Panels ----------
// Inset panel. Modeled in print orientation: back on the bed (z = 0),
// plank face up. Length along x, height along y.
module panel(len) {
  pl = len - 2 * inlay_gap;
  ph = panel_h - 2 * inlay_gap;
  c  = panel_chamfer;
  n  = round(ph / plank_pitch);
  difference() {
    // chamfer on the back edges (on the bed) as a lead-in
    hull() {
      translate([c, c, 0]) cube([pl - 2 * c, ph - 2 * c, eps]);
      translate([0, 0, c]) cube([pl, ph, panel_t - c]);
    }
    // plank grooves on the front face
    if (n > 1)
      for (i = [1 : n - 1])
        translate([-eps, i * (ph / n) - groove_w / 2, panel_t - groove_d])
          cube([pl + 2 * eps, groove_w, groove_d + eps]);
  }
}

// A panel in its installed position on a face in the XZ plane.
// The face is at y = 0 and the part material is at y > 0.
// x0 and z0 are the recess corner.
module panel_installed(len, z0) {
  translate([side_frame + inlay_gap, panel_t, z0 + inlay_gap])
    rotate([90, 0, 0]) panel(len);
}

// ---------- Recesses ----------
// Recess for 1 panel on a face in the XZ plane (face at y = 0).
module recess(len, z0) {
  translate([side_frame, -eps, z0])
    cube([len, panel_t + eps, panel_h]);
}

// Put a child module on all 4 side faces of a box (0..out_w, 0..out_d).
// The child gets the face length as $len.
module on_4_faces() {
  // front (y = 0)
  let($len = long_len) children();
  // back (y = out_d)
  translate([out_w, out_d, 0]) rotate([0, 0, 180])
    let($len = long_len) children();
  // left (x = 0)
  translate([0, out_d, 0]) rotate([0, 0, -90])
    let($len = short_len) children();
  // right (x = out_w)
  translate([out_w, 0, 0]) rotate([0, 0, 90])
    let($len = short_len) children();
}

// ---------- Body ----------
// Open box. The card lies flat on the floor.
// Latch: on the front top band, between the recesses. It goes up over
// the lid front. It does not cover a recess.
module body() {
  difference() {
    union() {
      cube([out_w, out_d, body_h]);
      latch();
    }
    // card cavity
    translate([wall, wall, floor_t])
      cube([in_w, in_d, body_h]);
    // finger pocket in the floor at the front edge
    // (clipped so it does not cut into the front wall)
    intersection() {
      translate([out_w / 2, wall, floor_t - pocket_d])
        hull() {
          translate([-pocket_w / 2 + pocket_l, 0, 0])
            cylinder(d = 2 * pocket_l, h = pocket_d + eps);
          translate([ pocket_w / 2 - pocket_l, 0, 0])
            cylinder(d = 2 * pocket_l, h = pocket_d + eps);
        }
      translate([wall, wall, 0]) cube([in_w, in_d, body_h]);
    }
    // 2 panel recesses on each side
    for (z0 = body_panel_z) on_4_faces() recess($len, z0);
  }
}

// Latch on the body front. Profile in the YZ plane:
// - 45 degree underside from the top of the upper recess (no flat overhang)
// - fit_gap clearance to the lid front face above the body top
module latch() {
  z0 = body_panel_z[1] + panel_h;   // top of the upper recess
  zt = body_h + latch_over;         // top of the latch
  translate([out_w / 2 - latch_w / 2, 0, 0])
    rotate([90, 0, 90])
      linear_extrude(latch_w)
        polygon([
          [eps,       z0],
          [-latch_t,  z0 + latch_t],
          [-latch_t,  zt],
          [-fit_gap,  zt],
          [-fit_gap,  body_h],
          [eps,       body_h]
        ]);
}

// ---------- Lid ----------
// Modeled with z = 0 at the lid bottom edge. The lip goes below z = 0
// into the body. Print the lid upside down (top face on the bed).
module lid() {
  lip_o_w = in_w - 2 * fit_gap;
  lip_o_d = in_d - 2 * fit_gap;
  hollow_h = lid_h - lid_top_t;
  union() {
    difference() {
      cube([out_w, out_d, lid_h]);
      // hollow under the top (same size as the lip interior)
      translate([wall + fit_gap + lip_t, wall + fit_gap + lip_t, -eps])
        cube([lip_o_w - 2 * lip_t, lip_o_d - 2 * lip_t, hollow_h + eps]);
      // 1 panel recess on each side
      for (z0 = lid_panel_z) on_4_faces() recess($len, z0);
      // creeper face in the top
      creeper_cut();
    }
    // lip that goes into the body
    translate([wall + fit_gap, wall + fit_gap, -lip_h])
      difference() {
        cube([lip_o_w, lip_o_d, lip_h + eps]);
        translate([lip_t, lip_t, -eps])
          cube([lip_o_w - 2 * lip_t, lip_o_d - 2 * lip_t, lip_h + 3 * eps]);
      }
  }
}

// Creeper face, engraved into the lid top. Row 0 is at the back (+y).
module creeper_cut() {
  cx = out_w / 2;
  cy = out_d / 2;
  p  = face_pixel;
  for (r = [0 : 7], c = [0 : 7])
    if (creeper[r][c] == 1)
      translate([cx + (c - 4) * p, cy + (3 - r) * p, lid_h - face_depth])
        cube([p, p, face_depth + eps]);
}

// ---------- Output ----------
// Lid in print orientation: top face on the bed.
module lid_print() {
  translate([0, out_d, lid_h]) rotate([180, 0, 0]) lid();
}

// 1 print plate: 6 long and 6 short panels.
module panel_plate() {
  step = panel_h + 3;
  for (i = [0 : 5]) {
    translate([0, i * step, 0]) panel(long_len);
    translate([long_len + 5, i * step, 0]) panel(short_len);
  }
}

// Closed box with all 12 panels installed.
module assembled() {
  body();
  translate([0, 0, body_h]) lid();
  for (z0 = body_panel_z) on_4_faces() panel_installed($len, z0);
  for (z0 = lid_panel_z)
    translate([0, 0, body_h]) on_4_faces() panel_installed($len, z0);
}

if (part == "body") {
  body();
} else if (part == "lid") {
  lid_print();
} else if (part == "panel_long") {
  panel(long_len);
} else if (part == "panel_short") {
  panel(short_len);
} else if (part == "panels") {
  panel_plate();
} else if (part == "both") {
  body();
  translate([0, out_d + 15, 0]) lid_print();
} else if (part == "assembled") {
  assembled();
}
