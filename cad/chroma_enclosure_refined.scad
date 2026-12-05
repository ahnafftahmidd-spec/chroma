// =====================================================================
//  PROJECT CHROMA - parametric keychain enclosure (OpenSCAD)
//  Wireless 8x8 WS2812B matrix keychain: ESP32-C3 DevKitM-1, 1200 mAh
//  LiPo, MT3608 boost, TP4056 USB-C charger, tactile button.
//
//  PARTS (all separate prints):
//   body      main enclosure (display seat, ports, posts, key lug)
//   diffuser  translucent front panel + light-baffle grid (from front)
//   retainer  thin ring that clamps the matrix PCB from behind
//   tray      removable electronics deck (ESP32, battery, MT3608, TP4056,
//             button cradle, cable channels)
//   cover     rear cover, 2x M2 screws + perimeter lip
//   button    button cap (plunger)
//
//  COORDINATES (model frame): front face of body = z 0, +z goes toward
//  the rear. Looking at the REAR (from +z): +x right, +y up (key lug).
//  Preview modes flip the model so the FRONT faces you.
//
//  REFINEMENT: battery uses low locating rails + soft strap slots; no rigid
//  clips press on the LiPo pouch. Hardware dimensions remain placeholders.
//  STATUS TAGS:  [BRIEF] given in brief   [DATASHEET] typical datasheet
//                [ESTIMATE] typical value, unmeasured   [MEASURE] must be
//                measured on your real part before printing.
//  Nothing marked [ESTIMATE]/[MEASURE] is a verified dimension.
// =====================================================================

/* [View] */
view_mode = "assembled"; // "assembled","exploded","internal","body","cover","diffuser","print","tray","retainer","button"
explode_gap = 20;        // exploded spacing (mm)
show_electronics = true;
show_screws = true;
internal_cutaway = false; // internal mode: cut model in half
$fn = 48;                 // use 96 for final export
eps = 0.01;

/* [Print tolerances] */
tol_fit   = 0.20; // per side, sliding fits (FDM)
tol_loose = 0.30; // per side, module pockets
tol_press = 0.15; // per side, diffuser (crush ribs add interference)

/* [Enclosure] */
body_w_override = 0;  // 0 = auto-size from layout
body_h_override = 0;
body_d_override = 0;
wall = 2.0;
body_r = 6.0;         // outer corner radius
cav_r = 2.5;          // inner cavity corner radius (>=1.6 for body_r 6)
edge_front = 1.8;     // front edge fillet (body_r >= 2*edge_front)
edge_rear = 0.8;      // cover rear edge fillet
cover_t = 2.0;        // rear cover thickness
lip_h = 1.6;          // cover plug lip height
lip_t = 1.2;          // cover plug lip thickness
tray_t = 2.0;         // electronics tray plate thickness

/* [Display - 8x8 WS2812B matrix] */
mx_cols = 8;          // [BRIEF]
mx_rows = 8;          // [BRIEF]
mx_pcb_w = 64.0;      // [MEASURE]
mx_pcb_h = 64.0;      // [MEASURE]
mx_pcb_t = 1.6;       // [ESTIMATE]
mx_pitch = 8.0;       // LED spacing [MEASURE]
mx_led = 5.0;         // 5050 package [DATASHEET]
mx_led_h = 1.6;       // LED height above PCB [DATASHEET]
mx_back_h = 1.0;      // back-side parts/solder height [MEASURE]
disp_margin = 0.5;    // window margin around LED field
disp_open_w = (mx_cols-1)*mx_pitch + mx_led + 2*disp_margin;
disp_open_h = (mx_rows-1)*mx_pitch + mx_led + 2*disp_margin;
mx_pocket_w = mx_pcb_w + 2*tol_fit;
mx_pocket_h = mx_pcb_h + 2*tol_fit;
shoulder_min = 3.5;   // min solid ring around matrix pocket

/* [Diffuser] */
diff_t = 1.5;
diff_overlap = 2.5;   // diffuser extends this far beyond the window
diff_gap = 1.0;       // diffuser rear -> LED top clearance
diff_grid = true;     // light-baffle grid on diffuser rear
diff_rib_t = 0.8;
diff_w = disp_open_w + 2*diff_overlap;
diff_h = disp_open_h + 2*diff_overlap;
diff_rib_h = diff_gap + mx_led_h - 0.3;
diff_pocket_w = diff_w + 2*tol_press;
diff_pocket_h = diff_h + 2*tol_press;
bezel_w = 1.6;        // raised protective bezel width
bezel_h = 0.6;        // raised bezel height (diffuser sits this far below rim)

/* [Battery - 1200 mAh LiPo] */
batt_l = 50.0;        // [MEASURE] placeholder
batt_w = 34.0;        // [MEASURE]
batt_t = 6.5;         // [MEASURE]
batt_edge_clear = 1.0; // clearance around pouch; [MEASURE after battery arrives]
batt_rail_h = 2.0;     // low locating rails only; do not clamp pouch
batt_strap_w = 8.0;    // soft hook-and-loop strap width
batt_strap_y = 12.0;   // distance of strap slots from battery centreline

/* [ESP32-C3 DevKitM-1 dual USB-C] */
esp_l = 52.0;         // [MEASURE]
esp_w = 26.0;         // [MEASURE]
esp_pcb_t = 1.2;      // [ESTIMATE]
esp_mod_h = 3.4;      // module/USB side height [ESTIMATE]
esp_mod_l = 18.0;     // module footprint (antenna end) [ESTIMATE]
esp_mod_w = 13.0;
esp_hdr_h = 2.5;      // header height on rear (trimmed pins) [MEASURE]
esp_usb_w = 8.9;      // USB-C receptacle width [DATASHEET-ish]
esp_usb_h = 3.3;
esp_usb_overhang = 0.5; // receptacle past PCB edge [MEASURE]
esp_usb_y = [-6.5, 6.5]; // connector centres from board centreline [MEASURE]
wire_room = 2.0;      // jumper wire room above headers

/* [MT3608 boost] */
mt_l = 37.0; mt_w = 17.0; mt_pcb_t = 1.2; // [MEASURE]
mt_comp_h = 4.0;      // tallest part above PCB [MEASURE]
mt_pad = 1.5;         // stand-off under PCB
mt_pot = [-6.0, 3.5]; // trimmer position from centre, local [MEASURE]
cover_pot_access = true;

/* [TP4056 USB-C charger] */
tp_l = 26.0; tp_w = 17.0; tp_pcb_t = 1.2; // [MEASURE]
tp_pad = 1.5;
tp_usb_w = 9.0; tp_usb_h = 3.3;           // [MEASURE]
tp_usb_overhang = 0.8;                    // [MEASURE]

/* [USB openings] */
usb_plug_w = 11.0;    // plug overmould width [ESTIMATE]
usb_plug_h = 6.0;     // plug overmould height [ESTIMATE]

/* [Button - 6x6 tactile, side mounted] */
btn_body = 6.0;       // [DATASHEET typical]
btn_depth = 3.5;      // body length along press axis
btn_act = 0.8;        // actuator length
btn_cap_d = 5.0;
btn_flange_d = 7.0;
btn_flange_t = 1.0;
btn_recess = 0.6;     // cap tip sits this far inside the wall surface
btn_gap = 0.3;
btn_hole = btn_cap_d + 0.4;

/* [Screws - M2 self-tapping into printed posts] */
screw_d = 2.0; screw_len = 8.0; screw_head_d = 3.8; screw_head_h = 1.3;
pilot_d = 1.7; pilot_depth = 6.5;
clear_d = 2.4; cb_d = 4.4; cb_depth = 1.3;
post_r = 2.9;

/* [Keychain loop] */
lug_hole_d = 5.0;
lug_r = 7.5;
neck_w = 16.0;
lug_up = 6.0;         // lug hole centre above body top edge

/* [Layout] */
ch_w = 6.4;           // vertical channel between module columns (holds screw posts)
g_t = 0.8;            // cradle guide wall thickness
g_l = 5.0;            // cradle guide segment length
lug_wall_extra = 2.0; // extra solid behind keyring lug
hook_lip = 0.8;

/* [Branding] */
brand_text = "CHROMA";
brand_depth = 0.4;

// ---------------- derived: z levels (from front) ----------------
z_ledge     = diff_t;                    // diffuser seat
z_led_top   = z_ledge + diff_gap;
z_pcb_front = z_led_top + mx_led_h;      // PCB front face seats here
z_pcb_back  = z_pcb_front + mx_pcb_t;
ret_t       = mx_back_h + 0.1;
z_shoulder  = z_pcb_back + ret_t;        // tray seat
base_t      = z_shoulder;                // solid front deck thickness
tray_top    = z_shoulder + tray_t;
esp_stand   = esp_mod_h + 0.5;
z_esp_bot   = tray_top + esp_stand;

// ---------------- derived: plan layout ----------------
esp_wall_gap = esp_usb_overhang + 1.0;
col_L = esp_wall_gap + esp_l + 2*tol_loose + g_t;
col_R = max(mt_w, tp_w) + 2*tol_loose + 2*g_t + 0.3;
btn_cradle_w = btn_body + 0.4 + 1.6;
strip_h = btn_cradle_w + 0.4 + 2*g_t;
in_w_auto = col_L + ch_w + col_R;
in_h_auto = (g_t+0.3) + (esp_w+2*tol_loose) + strip_h + (batt_w+2*tol_loose)
          + (lug_wall_extra + 0.3 + g_t);
in_w = body_w_override > 0 ? body_w_override - 2*wall
     : max(in_w_auto, mx_pocket_w + 2*shoulder_min);
in_h = body_h_override > 0 ? body_h_override - 2*wall
     : max(in_h_auto, mx_pocket_h + 2*shoulder_min);
body_w = in_w + 2*wall;
body_h = in_h + 2*wall;
X = in_w/2;
Y = in_h/2;
body_d_auto = max(z_esp_bot + esp_pcb_t + esp_hdr_h + wire_room,
                  tray_top + batt_t + 1.1 + 1.6,
                  tray_top + mt_pad + mt_pcb_t + mt_comp_h + 1.5);
body_d = body_d_override > 0 ? body_d_override : body_d_auto;

esp_cx  = -X + esp_wall_gap + (esp_l + 2*tol_loose)/2;
esp_cy  = -Y + (g_t+0.3) + (esp_w + 2*tol_loose)/2;
batt_cx = -X + (g_t+0.3) + (batt_l + 2*tol_loose)/2;
batt_cy = Y - (lug_wall_extra + 0.3 + g_t) - (batt_w + 2*tol_loose)/2;
esp_top_y = esp_cy + (esp_w + 2*tol_loose)/2;
batt_bot_y = batt_cy - (batt_w + 2*tol_loose)/2;
strip_cy = (esp_top_y + batt_bot_y)/2;
rc_x  = X - col_R/2;
tp_cy = -Y + (tp_usb_overhang + 0.7) + (tp_l + 2*tol_loose)/2;
mt_cy = tp_cy + (tp_l + 2*tol_loose)/2 + 3.0 + (mt_l + 2*tol_loose)/2;
x_ch  = (col_L - col_R)/2;      // channel / screw-post centre line
post_y = Y - post_r + 0.4;
lug_cy = body_h/2 + lug_up;
mx_wire_slot = [x_ch, 0];

z_esp_usb = z_esp_bot - esp_usb_h/2;
z_tp_bot  = tray_top + tp_pad;
z_tp_usb  = z_tp_bot + tp_pcb_t + tp_usb_h/2;
btn_cz    = tray_top + 0.4 + (btn_body + 0.2)/2;
btn_sw_x0 = -X + btn_flange_t + btn_gap + btn_act;
btn_sw_cx = btn_sw_x0 + btn_depth/2;

// colours
c_body = [0.14,0.14,0.16]; c_tray = [0.30,0.30,0.33]; c_ring = [0.2,0.2,0.22];
c_diff = [0.96,0.96,0.96,0.55];

// =====================================================================
//  1. configuration()  - echoes summary and sanity warnings
// =====================================================================
module configuration(){
  echo(str("CHROMA body ", body_w, " x ", body_h, " x ", body_d, " mm, +", cover_t,
           " cover, lug extends ", lug_cy + lug_r - body_h/2, " mm"));
  echo(str("Display window ", disp_open_w, " x ", disp_open_h, "  diffuser ", diff_w, " x ", diff_h));
  if (disp_open_w > mx_pcb_w - 1.6) echo("WARNING: display window leaves <0.8 mm PCB seat per side");
  if (ch_w < 2*post_r + 0.4) echo("WARNING: channel too narrow for screw posts");
  if (body_d < tray_top + batt_t + 2.7) echo("WARNING: body depth too small for battery");
  if (body_r < 2*edge_front + 0.1) echo("WARNING: body_r must be >= 2*edge_front");
  if (cav_r < 1.6) echo("WARNING: cavity corner radius too small for outer radius");
  if (batt_l <= 0 || batt_w <= 0 || batt_t <= 0) echo("ERROR: battery dimensions must be positive");
  if (batt_l + 2*tol_loose > in_w || batt_w + 2*tol_loose > in_h)
    echo("WARNING: battery placeholder exceeds available plan area");
  if (esp_l + 2*tol_loose > in_w || esp_w + 2*tol_loose > in_h)
    echo("WARNING: ESP32 placeholder exceeds available plan area");
  if (body_d < z_esp_bot + esp_pcb_t + esp_hdr_h + wire_room)
    echo("WARNING: ESP32 header/wire clearance is insufficient");
  echo("NOTE: all [MEASURE] dimensions must be checked against the purchased modules before printing.");
}
configuration();

// =====================================================================
//  2. basic shapes
// =====================================================================
module rrect(w, h, r){ offset(r=r) square([w-2*r, h-2*r], center=true); }

// rounded box, front face at z=0. ef/eb = front/rear edge fillet radii.
module rounded_box(w, h, d, r, ef=0, eb=0){
  hull() for (sx=[-1,1], sy=[-1,1])
    translate([sx*(w/2-r), sy*(h/2-r), 0]) {
      translate([0,0,ef]) cylinder(r=r, h=d-ef-eb);
      if (ef > 0) translate([0,0,ef]) rotate_extrude() translate([r-ef,0]) circle(r=ef);
      if (eb > 0) translate([0,0,d-eb]) rotate_extrude() translate([r-eb,0]) circle(r=eb);
    }
}

module rounded_disc(r, t, ef=0, eb=0){
  rotate_extrude() hull(){
    if (ef > 0) translate([r-ef, ef]) circle(r=ef); else translate([r-0.01,0]) square([0.01,0.01]);
    if (eb > 0) translate([r-eb, t-eb]) circle(r=eb); else translate([r-0.01,t-0.01]) square([0.01,0.01]);
    square([0.01, t]);
  }
}

module cavity2d(){ rrect(in_w, in_h, cav_r); }

// stadium port slot extruded along +x (centred)
module port_slot(w, h, d){
  rotate([0,90,0]) linear_extrude(height=d, center=true) rrect(h, w, h/2-0.05);
}

// =====================================================================
//  14. keychain_loop()  - integrated lug (teardrop silhouette)
// =====================================================================
module lug_solid(t, ef, eb){
  hull(){
    translate([0, lug_cy, 0]) rounded_disc(lug_r, t, ef, eb);
    translate([0, body_h/2 + 2.2, 0]) rounded_box(neck_w, 8, t, 4, ef, eb);
  }
}
module keychain_loop(){ lug_solid(body_d, edge_front, 0); }

module keychain_hole(){
  translate([0, lug_cy, -1]) cylinder(d=lug_hole_d, h=body_d+2);
  translate([0, lug_cy, -eps]) cylinder(d1=lug_hole_d+1.6, d2=lug_hole_d, h=0.8);
  translate([0, lug_cy, body_d-0.8]) cylinder(d1=lug_hole_d, d2=lug_hole_d+1.6, h=0.8+eps);
}

// =====================================================================
//  5. display_bezel() + matrix_mount() + diffuser pocket
// =====================================================================
module display_bezel(){   // raised protective rim around diffuser
  translate([0,0,-bezel_h]) linear_extrude(bezel_h+eps) difference(){
    rrect(diff_pocket_w + 2*bezel_w, diff_pocket_h + 2*bezel_w, 2.4);
    rrect(diff_pocket_w, diff_pocket_h, 1.2);
  }
}

module diffuser_pocket(){ // negative volume, open to the front
  translate([0,0,-bezel_h-1]) linear_extrude(z_ledge + bezel_h + 1 + eps)
    rrect(diff_pocket_w, diff_pocket_h, 1.2);
  // thumb notch at bottom edge for lifting the diffuser out
  translate([0, -(diff_pocket_h/2 + 0.4), -bezel_h-1]) cylinder(r=3.0, h=z_ledge + 0.8 + bezel_h + 1);
}

module diffuser_crush_ribs(){ // tiny crush ribs for friction fit
  hz = z_ledge - 0.2;
  for (s=[-1,1]) {
    translate([s*diff_pocket_w/2, 0, hz/2]) cube([0.5, 8, hz], center=true);
    for (x=[-12,12]) translate([x, s*diff_pocket_h/2, hz/2]) cube([8, 0.5, hz], center=true);
  }
}

module matrix_mount(){    // negative: LED window + PCB pocket
  translate([0,0,z_ledge-eps]) linear_extrude(z_pcb_front - z_ledge + 2*eps)
    rrect(disp_open_w, disp_open_h, 0.6);
  translate([0,0,z_pcb_front-eps]) linear_extrude(z_shoulder - z_pcb_front + 2*eps)
    rrect(mx_pocket_w, mx_pocket_h, 0.8);
}

module matrix_retainer(){ // clamps PCB back perimeter; gap on +x for wires
  translate([0,0,z_pcb_back]) linear_extrude(ret_t) difference(){
    rrect(mx_pocket_w - 0.3, mx_pocket_h - 0.3, 0.8);
    rrect(mx_pcb_w - 6, mx_pcb_h - 6, 0.8);
    translate([mx_pocket_w/2 - 5, -9]) square([10, 18]);
  }
}

// =====================================================================
//  4. main body
// =====================================================================
module shell_outer(){
  rounded_box(body_w, body_h, body_d, body_r, edge_front, 0);
  keychain_loop();
}
module cavity_solid(){
  translate([0,0,z_shoulder]) linear_extrude(body_d - z_shoulder + 1) cavity2d();
}
module cover_posts(){
  for (s=[-1,1]) translate([x_ch, s*post_y, z_shoulder-0.2])
    cylinder(r=post_r, h=body_d - z_shoulder + 0.2);
  // extra solid behind keyring lug
  translate([-(neck_w/2+1), Y - lug_wall_extra, z_shoulder-0.2])
    cube([neck_w+2, lug_wall_extra+0.5, body_d - z_shoulder + 0.2]);
}
module pilot_holes(){
  for (s=[-1,1]) translate([x_ch, s*post_y, body_d - pilot_depth]) cylinder(d=pilot_d, h=pilot_depth+1);
}

// =====================================================================
//  13. usb_cutouts() + button opening
// =====================================================================
module usb_cutouts(){
  for (yy = esp_usb_y)                       // ESP32 dual USB-C, left wall
    translate([-X - wall/2, esp_cy + yy, z_esp_usb]) port_slot(usb_plug_w, usb_plug_h, wall+3);
  translate([rc_x, -Y - wall/2, z_tp_usb]) rotate([0,0,90])   // TP4056 USB-C, bottom wall
    port_slot(usb_plug_w, usb_plug_h, wall+3);
}
module button_opening(){
  translate([-X - wall/2, strip_cy, btn_cz]) rotate([0,90,0]) cylinder(d=btn_hole, h=wall+3, center=true);
}

module main_enclosure(){
  difference(){
    union(){
      difference(){
        union(){ shell_outer(); display_bezel(); }
        cavity_solid();
        diffuser_pocket();
        matrix_mount();
      }
      cover_posts();
      diffuser_crush_ribs();
    }
    usb_cutouts();
    button_opening();
    keychain_hole();
    pilot_holes();
  }
}

// =====================================================================
//  diffuser (separate part)
// =====================================================================
module diffuser_grid2d(){
  ow = disp_open_w - 0.5; oh = disp_open_h - 0.5;
  difference(){ square([ow,oh], center=true); square([ow-2*diff_rib_t, oh-2*diff_rib_t], center=true); }
  for (i=[-(mx_cols/2-1):(mx_cols/2-1)]) translate([i*mx_pitch,0]) square([diff_rib_t, oh], center=true);
  for (j=[-(mx_rows/2-1):(mx_rows/2-1)]) translate([0,j*mx_pitch]) square([ow, diff_rib_t], center=true);
}
module diffuser(){        // front face at z=0
  linear_extrude(diff_t) rrect(diff_w, diff_h, 1.0);
  if (diff_grid) translate([0,0,diff_t-eps]) linear_extrude(diff_rib_h+eps) diffuser_grid2d();
}

// =====================================================================
//  rear_cover()  + branding()
// =====================================================================
module cover_lip(){
  translate([0,0,body_d - lip_h]) linear_extrude(lip_h + eps) difference(){
    offset(r=-tol_fit) cavity2d();
    offset(r=-tol_fit-lip_t) cavity2d();
    for (s=[-1,1]) translate([x_ch, s*post_y]) circle(r=post_r+0.3);
    translate([-(neck_w/2+1.3), Y-lug_wall_extra-0.3]) square([neck_w+2.6, lug_wall_extra+1]);
  }
}
module cover_pegs(){      // press tray and button switch down
  peg_len = body_d - tray_top - 0.2;
  for (s=[-1,1]) translate([x_ch, s*(Y-12), body_d - peg_len]) cylinder(d=3.6, h=peg_len+eps);
  sw_top = btn_cz + btn_body/2;
  bl = body_d - sw_top - 0.2;
  translate([btn_sw_cx, strip_cy, body_d - bl]) cylinder(d=4, h=bl+eps);
}
module branding(){
  translate([0, -(body_h/2 - 10), body_d + cover_t - brand_depth])
    linear_extrude(brand_depth+0.1)
      text(brand_text, size=5, font="Liberation Sans:style=Bold", halign="center", valign="center", spacing=1.2);
  for (i=[0:1], j=[0:1])
    translate([-1.6 + i*3.2, -(body_h/2 - 19) + j*3.2 - 1.6, body_d + cover_t - brand_depth])
      linear_extrude(brand_depth+0.1) square(2.4, center=true);
}
module rear_cover(){
  difference(){
    union(){
      translate([0,0,body_d]) rounded_box(body_w, body_h, cover_t, body_r, 0, edge_rear);
      translate([0,0,body_d]) lug_solid(cover_t, 0, edge_rear);
      cover_lip();
      cover_pegs();
    }
    for (s=[-1,1]) {
      translate([x_ch, s*post_y, body_d-0.1]) cylinder(d=clear_d, h=cover_t+0.3);
      translate([x_ch, s*post_y, body_d+cover_t-cb_depth]) cylinder(d=cb_d, h=cb_depth+0.1);
    }
    translate([0, lug_cy, body_d-1]) cylinder(d=lug_hole_d, h=cover_t+2);
    if (cover_pot_access)
      translate([rc_x - mt_pot[1], mt_cy + mt_pot[0], body_d-1]) cylinder(d=3.4, h=cover_t+2);
    branding();
  }
}

// =====================================================================
//  electronics mounts (on tray)
// =====================================================================
// generic cradle: l along x, USB end at -x. stand = PCB height above tray.
module board_cradle(l, w, stand, t, end_guide=[true,true], hook=[false,false]){
  hl = l/2 + tol_loose;
  hw = w/2 + tol_loose;
  gh = stand + t + 0.2;
  ghh = stand + t + 1.1;
  if (stand > 0.05)
    for (sx=[-1,1], sy=[-1,1])
      translate([sx*(l/2-1.0), sy*(w/2-1.0), 0]) translate([-1,-1,-eps]) cube([2,2,stand+eps]);
  for (sx=[-1,1], sy=[-1,1]) {
    h_ = hook[(sx+1)/2] ? ghh : gh;
    translate([sx*(hl - g_l/2), sy*(hw + g_t/2), h_/2 - eps]) cube([g_l, g_t, h_+eps], center=true);
  }
  for (sx=[-1,1]) if (end_guide[(sx+1)/2])
    for (sy=[-1,1]) {
      h_ = hook[(sx+1)/2] ? ghh : gh;
      translate([sx*(hl + g_t/2), sy*(hw - g_l/2 + g_t/2), h_/2 - eps])
        cube([g_t, g_l+g_t, h_+eps], center=true);
      if (hook[(sx+1)/2])
        translate([sx*(hl - hook_lip/2), sy*(hw - g_l/2 + g_t/2), stand+t+0.3+0.4])
          cube([hook_lip+eps, g_l+g_t, 0.8], center=true);
    }
}

module esp32_mount(){
  translate([esp_cx, esp_cy, tray_top]) board_cradle(esp_l, esp_w, esp_stand, esp_pcb_t, [false,true], [false,true]);
}
module battery_holder(){   // low locating rails; pouch is retained by a soft strap
  // Never use rigid hooks over a LiPo pouch. Keep the top face unobstructed.
  rail_t = 1.2;
  rail_h = batt_rail_h;
  bw = batt_w + 2*tol_loose;
  bl = batt_l + 2*tol_loose;
  translate([batt_cx, batt_cy, tray_top]) {
    // Four short corner stops leave the pouch edges visible and removable.
    for (sx=[-1,1], sy=[-1,1])
      translate([sx*(bl/2-5), sy*(bw/2-5), rail_h/2])
        cube([10,10,rail_h], center=true);
    // Two low side rails prevent lateral movement without squeezing the pouch.
    for (sy=[-1,1])
      translate([0, sy*(bw/2+rail_t/2), rail_h/2])
        cube([bl-12,rail_t,rail_h], center=true);
  }
}
module boost_converter_mount(){
  translate([rc_x, mt_cy, tray_top]) rotate([0,0,90]) board_cradle(mt_l, mt_w, mt_pad, mt_pcb_t, [true,true], [false,false]);
}
module charger_mount(){    // USB end (-x local) -> -y wall
  translate([rc_x, tp_cy, tray_top]) rotate([0,0,90]) board_cradle(tp_l, tp_w, tp_pad, tp_pcb_t, [false,true], [false,false]);
}

module button_cradle(){
  fl = 0.4; hh = fl + btn_body + 0.2 + 0.4;
  translate([-X+1.4, strip_cy-4, tray_top-eps]) cube([5.5, 8, fl+eps]);
  for (yy=[-4.0, 3.2]) translate([-X+1.4, strip_cy+yy, tray_top-eps]) cube([5.5, 0.8, hh+eps]);
  translate([-X+5.7, strip_cy-4, tray_top-eps]) cube([1.2, 8, hh+eps]);
}
module cap_local(){        // press axis = x, flange at x 0..t, shaft toward -x
  rotate([0,90,0]) cylinder(d=btn_flange_d, h=btn_flange_t);
  translate([-(wall-btn_recess),0,0]) rotate([0,90,0]) cylinder(d=btn_cap_d, h=wall-btn_recess+eps);
}
module button_cap(){ translate([-X, strip_cy, btn_cz]) cap_local(); }
module button_assembly(){ button_cradle(); button_cap(); }

module internal_cable_channels(){   // negative grooves in tray top
  gd = 0.7;
  translate([x_ch-1.5, -20, tray_top-gd]) cube([3, 36, gd+1]);                       // trunk
  bx = batt_cx + batt_l/2 - 2;
  translate([bx, batt_cy-1.5, tray_top-gd]) cube([x_ch-bx, 3, gd+1]);               // battery lead
  ex = esp_cx + esp_l/2 - 6;
  translate([ex, -21.5, tray_top-gd]) cube([x_ch-ex, 3, gd+1]);                      // ESP header lead
}

module tray_outline2d(){
  difference(){
    offset(r=-tol_loose) cavity2d();
    for (s=[-1,1]) translate([x_ch, s*post_y]) circle(r=post_r+0.4);
    translate([-(neck_w/2+1.3), Y-lug_wall_extra-0.3]) square([neck_w+2.6, lug_wall_extra+1]);
  }
}
module tray(){
  difference(){
    translate([0,0,z_shoulder]) linear_extrude(tray_t) tray_outline2d();
    translate([mx_wire_slot[0], mx_wire_slot[1], z_shoulder-1]) linear_extrude(tray_t+2) rrect(3.6, 14, 1.7);
    // Slots for a soft battery-retention strap (no rigid pressure on the LiPo).
    for (sy=[-1,1])
      translate([batt_cx, batt_cy + sy*batt_strap_y, z_shoulder-1])
        linear_extrude(tray_t+2) rrect(batt_strap_w, 2.4, 1.1);
    internal_cable_channels();
  }
  esp32_mount(); battery_holder(); boost_converter_mount(); charger_mount(); button_cradle();
}

// =====================================================================
//  placeholder electronics (visual only)
// =====================================================================
module matrix_model(){
  color([0.08,0.09,0.12]) translate([0,0,z_pcb_front]) linear_extrude(mx_pcb_t) square([mx_pcb_w, mx_pcb_h], center=true);
  color([0.95,0.93,0.85]) for (i=[0:mx_cols-1], j=[0:mx_rows-1])
    translate([(i-(mx_cols-1)/2)*mx_pitch - mx_led/2, (j-(mx_rows-1)/2)*mx_pitch - mx_led/2, z_led_top])
      cube([mx_led, mx_led, mx_led_h]);
}
module esp32_model(){
  translate([esp_cx, esp_cy, z_esp_bot]) {
    color([0.1,0.3,0.6]) translate([-esp_l/2,-esp_w/2,0]) cube([esp_l, esp_w, esp_pcb_t]);
    color([0.7,0.7,0.72]) translate([esp_l/2-esp_mod_l-1, -esp_mod_w/2, -esp_mod_h]) cube([esp_mod_l, esp_mod_w, esp_mod_h]);
    color([0.8,0.8,0.85]) for (yy=esp_usb_y)
      translate([-esp_l/2-esp_usb_overhang, yy-esp_usb_w/2, -esp_usb_h]) cube([8+esp_usb_overhang, esp_usb_w, esp_usb_h]);
    color([0.1,0.1,0.1]) for (sy=[-1,1])
      translate([-esp_l/2+3, sy*(esp_w/2-1.5)-1.27, esp_pcb_t]) cube([esp_l-6, 2.54, esp_hdr_h]);
  }
}
module battery_model(){
  translate([batt_cx, batt_cy, tray_top]) {
    color([0.85,0.6,0.15]) translate([-batt_l/2,-batt_w/2,0]) cube([batt_l, batt_w, batt_t]);
    color("red") translate([batt_l/2, -2.5, 1]) cube([6,1.5,1.5]);
    color("black") translate([batt_l/2, 1, 1]) cube([6,1.5,1.5]);
  }
}
module charger_model(){
  translate([rc_x, tp_cy, z_tp_bot]) rotate([0,0,90]) {
    color([0.1,0.4,0.2]) translate([-tp_l/2,-tp_w/2,0]) cube([tp_l, tp_w, tp_pcb_t]);
    color([0.8,0.8,0.85]) translate([-tp_l/2-tp_usb_overhang, -tp_usb_w/2, tp_pcb_t]) cube([8+tp_usb_overhang, tp_usb_w, tp_usb_h]);
  }
}
module boost_model(){
  translate([rc_x, mt_cy, tray_top + mt_pad]) rotate([0,0,90]) {
    color([0.1,0.3,0.7]) translate([-mt_l/2,-mt_w/2,0]) cube([mt_l, mt_w, mt_pcb_t]);
    color([0.2,0.2,0.2]) translate([-3,-4,mt_pcb_t]) cube([8,8,mt_comp_h]);
    color([0.1,0.2,0.8]) translate([mt_pot[0]-2.5, mt_pot[1]-2.5, mt_pcb_t]) cube([5,5,3]);
  }
}
module button_model(){
  color([0.6,0.6,0.6]) translate([btn_sw_x0, strip_cy-btn_body/2, btn_cz-btn_body/2]) cube([btn_depth, btn_body, btn_body]);
}
module screws_model(){
  color([0.7,0.7,0.75]) for (s=[-1,1]) {
    translate([x_ch, s*post_y, body_d+cover_t-screw_head_h]) cylinder(d=screw_head_d, h=screw_head_h);
    translate([x_ch, s*post_y, body_d+cover_t-screw_len]) cylinder(d=screw_d, h=screw_len-screw_head_h+eps);
  }
}

// =====================================================================
//  17. assembly_preview(ex): ex=0 assembled, ex=1 exploded
// =====================================================================
module assembly_preview(ex=0, with_cover=true){
  d = explode_gap*ex;
  color(c_body) main_enclosure();
  color(c_diff) translate([0,0,-1.6*d]) diffuser();
  color(c_ring) translate([0,0,1.6*d]) matrix_retainer();
  color(c_tray) translate([0,0,2.4*d]) tray();
  color([1,0.55,0.2]) translate([-1.5*d,0,0]) button_cap();
  if (show_electronics) {
    translate([0,0,1.0*d]) matrix_model();
    translate([0,0,3.0*d]) battery_model();
    translate([0,0,3.6*d]) esp32_model();
    translate([0,0,3.6*d]) boost_model();
    translate([0,0,3.6*d]) charger_model();
    translate([0,0,2.8*d]) button_model();
  }
  if (with_cover) color(c_body) translate([0,0,5.2*d]) rear_cover();
  if (with_cover && show_screws) translate([0,0,6.4*d]) screws_model();
}
module viewer(){ rotate([0,180,0]) translate([0,0,-body_d/2]) children(); }
module half_cut(){
  if (internal_cutaway) difference(){ children(); translate([0,-300,-300]) cube([600,600,600]); }
  else children();
}

// =====================================================================
//  18. print orientations + layout
// =====================================================================
module print_body(){     translate([0,0,body_d]) rotate([0,180,0]) main_enclosure(); }
module print_cover(){    translate([0,0,body_d+cover_t]) rotate([0,180,0]) rear_cover(); }
module print_tray(){     translate([0,0,-z_shoulder]) tray(); }
module print_diffuser(){ diffuser(); }
module print_retainer(){ translate([0,0,-z_pcb_back]) matrix_retainer(); }
module print_button(){   translate([0,0,btn_flange_t]) rotate([0,90,0]) cap_local(); }

module print_layout(){
  gap = 12;
  r2 = -(body_h/2 + lug_up + lug_r + in_h/2 + gap);
  print_body();
  translate([body_w + gap, 0, 0]) print_cover();
  translate([0, r2, 0]) print_tray();
  translate([in_w/2 + diff_w/2 + gap, r2, 0]) print_diffuser();
  translate([in_w/2 + diff_w/2 + gap, r2 - diff_h/2 - mx_pocket_h/2 - gap, 0]) print_retainer();
  translate([in_w/2 + diff_w/2 + gap + 45, r2, 0]) print_button();
}

// =====================================================================
//  view_mode dispatcher
// =====================================================================
if (view_mode == "assembled") viewer() assembly_preview(0, true);
else if (view_mode == "exploded") viewer() assembly_preview(1, true);
else if (view_mode == "internal") viewer() half_cut() assembly_preview(0, false);
else if (view_mode == "body") print_body();
else if (view_mode == "cover") print_cover();
else if (view_mode == "diffuser") print_diffuser();
else if (view_mode == "tray") print_tray();
else if (view_mode == "retainer") print_retainer();
else if (view_mode == "button") print_button();
else if (view_mode == "print") print_layout();
else echo("Unknown view_mode");