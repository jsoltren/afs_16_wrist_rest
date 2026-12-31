// Wrist rest for the AllFightSticks 16" case, using the Hori Fighting Edge front profile.
// The top goes over the front metal edge of the case and butts against the plexiglass.
// Units: mm.  X = width of the stick, Y = depth (0 = front of the case, + = over the case), Z = height.

part = "full";         // [full, left, right, test, clash]  left, right and test stand on end, ready to print

plexi     = 1.5;       // [0, 1.5, 3.0]  thickness of your plexi, 0 for none: sets the height of the lip

width     = 394;       // matches the plexi; the case is 406.4 (16.00"). A half is 197
metal_top = 60.4;      // bottom of the foam pad to the top of the metal edge (calipers: 64.0 with 1.5 plexi, less 3.6)
panel     = 2.1;       // top of the metal edge to the top of the bare panel (calipers: 3.6 with 1.5 plexi)
lip       = 8.3;       // front of the case back to the lip's edge at the plexi: 8.8 by calipers, less 0.5 after a test print
edge_r    = 2.75;      // fillet along the inside corner under the lip = radius of the case's front top edge (measured)
crest_r   = 4;         // radius on the top edge, where the slope meets the flat top
clearance = 0.2;       // gap between the lip and the metal

// Magnets: discs glued into pockets in the back, against the steel front of the case
magnet_d     = 12;     // magnet diameter
magnet_t     = 2.0;    // magnet thickness
pocket_play  = 0.3;    // added to the diameter
pocket_sink  = 0.1;    // how far the magnet sits below the back face, for glue
magnet_z     = 38;     // height of the magnet centers
magnet_x     = [22, 73, 124, 175];  // from the outer end of each half: 4 per half, 8 in all

// Joint: a tapered tenon on the left half, a socket in the right half
tenon_len    = 14;
tenon_inset  = 10;     // wall around the socket
tenon_taper  = 0.7;    // how much each side leans in over the length
joint_play   = 0.10;   // gap per side when seated     ** raise this if the test joint will not close **
rib          = 0.2;    // height of the small ribs on the tenon that take up the gap

stack  = panel + plexi;       // top of the metal edge to the top of the lip
height = metal_top + stack;   // the whole profile scales with this, so its angles stay the same

// Hori profile, in pixels of hori-fighting-edge-profile-view.jpg
px_top    = 396.8;    // top surface
px_bottom = 782.4;    // underside of the body (rubber feet excluded)
px_crest  = 368.9;    // top flat meets the slope: placed at the front of the case
px_nose   = [25.1, 644.0];  // slope meets the front face
px_toe    = 0.8;      // front face meets the underside
px_toe_r  = 4;        // small radius on the bottom front edge

// One uniform scale, so every angle and proportion matches the Hori.
s = height / (px_bottom - px_top);
function pt(x, y) = [(x - px_crest) * s, (px_bottom - y) * s];

toe   = pt(px_toe, px_bottom);
nose  = pt(px_nose[0], px_nose[1]);
toe_r = px_toe_r * s;
front_angle = atan2(nose[1] - toe[1], nose[0] - toe[0]);   // ~80 degrees
toe_c = [toe[0] + toe_r / tan(front_angle / 2), toe_r];

slope_angle = atan2(height - nose[1], -nose[0]);   // ~36 degrees
crest_c = [crest_r * tan(slope_angle / 2), height - crest_r];

// Side view (Y, Z), with the flat top carried back to the plexi.
module outline() {
    polygon(concat(
        [[lip, 0], [lip, height]],
        [for (i = [0:12]) let (a = 90 + slope_angle * i / 12) crest_c + crest_r * [cos(a), sin(a)]],
        [nose],
        [for (i = [0:12])
            let (a = 90 + front_angle + (180 - front_angle) * i / 12)
            toe_c + toe_r * [cos(a), sin(a)]]
    ));
}

// Side view of the space the case needs. Its front top edge is rounded, which fillets the inside corner under the lip.
module case_space() {
    z = metal_top + clearance;
    polygon(concat(
        [[0, -1]],
        [for (i = [0:12]) let (a = 180 - 90 * i / 12) [edge_r + edge_r * cos(a), z - edge_r + edge_r * sin(a)]],
        [[lip + 1, z], [lip + 1, -1]]
    ));
}

module section() { difference() { outline(); case_space(); } }

// Everything below is built standing up: the profile lies in the XY plane and the outer end is at Z = 0.
module body(length, magnets) {
    difference() {
        linear_extrude(height = length) section();
        for (x = magnets) translate([0, magnet_z, x]) rotate([0, -90, 0])
            translate([0, 0, -1]) cylinder(d = magnet_d + pocket_play, h = magnet_t + pocket_sink + 1, $fn = 96);
    }
}

// Tenon cross-section, "in" mm inside the outline of the body. The lip is too thin to reach it.
module tenon_2d(in) { offset(r = 3, $fn = 48) offset(delta = -in - 3) section(); }

module tenon(play, length) {
    lean = tenon_taper * length / tenon_len;
    hull() {
        linear_extrude(height = 0.01) tenon_2d(tenon_inset - play);
        translate([0, 0, length - 0.01]) linear_extrude(height = 0.01) tenon_2d(tenon_inset + lean - play);
    }
}

// Ribs: points on the outline, moved in by the inset, with the outward normal of that side
slope_n = [-(height - nose[1]), -nose[0]] / norm([height - nose[1], nose[0]]);
rib_at = [[[0, 20], [1, 0]], [[0, 34], [1, 0]],                          // back
          [[-20, 0], [0, -1]], [[-42, 0], [0, -1]],                      // bottom
          [nose * 0.45 + [0, height] * 0.55, slope_n], [nose * 0.75 + [0, height] * 0.25, slope_n]];  // slope
module ribs() {
    r = 0.6; l = tenon_len - 2;
    for (q = rib_at) let (n = q[1], p = q[0] - n * (tenon_inset + r - rib)) hull() {
        translate(p) cylinder(r = r, h = 0.01, $fn = 24);
        translate(concat(p - n * tenon_taper * l / tenon_len, l)) cylinder(r = r, h = 0.01, $fn = 24);
    }
}

module left_half(length, magnets) {
    body(length, magnets);
    translate([0, 0, length - 0.01]) { tenon(0, tenon_len + 0.01); ribs(); }
}

// Built like the left half, with a socket. Mirrored for printing, because its outer end is the other one.
module right_half_unmirrored(length, magnets) {
    difference() {
        body(length, magnets);
        translate([0, 0, length]) mirror([0, 0, 1]) translate([0, 0, -0.01]) tenon(joint_play, tenon_len + 0.6);
    }
}
module right_half(length, magnets) { mirror([1, 0, 0]) right_half_unmirrored(length, magnets); }

echo(plexi = plexi, height = height, metal_top = metal_top, depth_in_front = -toe[0], lip_thickness = stack - clearance,
     nose_height = nose[1], front_angle = front_angle,
     slope_angle = slope_angle);

half = width / 2;
if (part == "full")       rotate([90, 0, 90]) body(width, concat(magnet_x, [for (x = magnet_x) width - x]));
else if (part == "left")  left_half(half, magnet_x);
else if (part == "right") right_half(half, magnet_x);
else if (part == "test") { left_half(6, []); translate([25, 0, 0]) right_half(18, [9]); }
else if (part == "clash") // what overlaps when the halves are together: should be slivers of rib only
    intersection() { left_half(half, []); translate([0, 0, width + 0.001]) mirror([0, 0, 1]) right_half_unmirrored(half, []); }
else assert(false, "part must be full, left, right, test or clash");
