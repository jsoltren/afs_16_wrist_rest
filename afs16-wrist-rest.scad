// Wrist rest for the AllFightSticks 16" case, using the Hori Fighting Edge front profile.
// The top goes over the front metal edge of the case and butts against the plexiglass.
// Units: mm.  X = width of the stick, Y = depth (0 = front of the case, + = over the case), Z = height.

width     = 16 * 25.4; // full width of the case (406.4)
height    = 64.8;      // bottom of the foam pad to the top of the plexi   ** check with calipers **
stack     = 3.35;      // top of the metal edge to the top of the plexi    ** check with calipers **
lip       = 3.7;       // front of the case back to the edge of the plexi  ** check with calipers **
clearance = 0.2;       // gap between the lip and the metal under it

// Hori profile, in pixels of hori-fighting-edge-profile-view.jpg
px_back   = 392;      // rear edge of the front trim, where the top panel starts: here, the plexi
px_top    = 396.8;    // top surface
px_bottom = 782.4;    // underside of the body (rubber feet excluded)
px_crest  = 368.9;    // top flat meets the slope
px_nose   = [25.1, 644.0];  // slope meets the front face
px_toe    = 0.8;      // front face meets the underside
px_toe_r  = 4;        // small radius on the bottom front edge

// One uniform scale, so every angle and proportion matches the Hori.
s = height / (px_bottom - px_top);
function pt(x, y) = [lip + (x - px_back) * s, (px_bottom - y) * s];

toe   = pt(px_toe, px_bottom);
nose  = pt(px_nose[0], px_nose[1]);
toe_r = px_toe_r * s;
front_angle = atan2(nose[1] - toe[1], nose[0] - toe[0]);   // ~80 degrees
toe_c = [toe[0] + toe_r / tan(front_angle / 2), toe_r];

module outline() {
    polygon(concat(
        [pt(px_back, px_bottom), pt(px_back, px_top), pt(px_crest, px_top), nose],
        [for (i = [0:12])
            let (a = 90 + front_angle + (180 - front_angle) * i / 12)
            toe_c + toe_r * [cos(a), sin(a)]]
    ));
}

module profile() {
    difference() {
        outline();
        // room for the case, under the lip
        translate([0, -1]) square([lip + 1, height - stack + clearance + 1]);
    }
}

echo(depth_in_front = -toe[0], top_flat = (px_back - px_crest) * s,
     lip_thickness = stack - clearance, nose_height = nose[1], front_angle = front_angle);
assert(lip <= (px_back - px_crest) * s + 1, "lip much deeper than the flat top: it gets thin at the front");

// Extrude the Y/Z profile along X.
rotate([90, 0, 90]) linear_extrude(height = width) profile();
