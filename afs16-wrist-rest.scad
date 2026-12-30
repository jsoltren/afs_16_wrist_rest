// Wrist rest for the AllFightSticks 16" case, using the Hori Fighting Edge front profile.
// The top goes over the front metal edge of the case and butts against the plexiglass.
// Units: mm.  X = width of the stick, Y = depth (0 = front of the case, + = over the case), Z = height.

part = "full";         // [full, left, right, test]  left, right and test stand on their outer end, ready to print

width     = 16 * 25.4; // full width of the case (406.4)
height    = 64.0;      // bottom of the foam pad to the top of the plexi (calipers)
stack     = 3.6;       // top of the metal edge to the top of the plexi (calipers)
lip       = 8.8;       // front of the case back to the edge of the plexi (calipers)
corner_r  = 3.65;      // outside radius of the case's top left and right corners (from the video)
clearance = 0.2;       // gap between the lip and the metal
test_len  = 15;        // length of the fit test

metal_top = height - stack;   // bottom of the foam pad to the top of the metal edge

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

// Side view (Y, Z), with the flat top carried back to the plexi.
module outline() {
    polygon(concat(
        [[lip, 0], [lip, height], [0, height], nose],
        [for (i = [0:12])
            let (a = 90 + front_angle + (180 - front_angle) * i / 12)
            toe_c + toe_r * [cos(a), sin(a)]]
    ));
}

// Front view (X, Z) of the space the case needs: rounded top corners, so the lip is filleted to follow them.
module case_front() {
    zc = metal_top - corner_r;
    r  = corner_r + clearance;
    a0 = acos(corner_r / r);   // where the enlarged arc meets the side of the case
    polygon(concat(
        [[-1, -1], [-1, zc + r * sin(a0)]],
        [for (i = [0:24]) let (a = 180 - a0 - (90 - a0) * i / 24) [corner_r + r * cos(a), zc + r * sin(a)]],
        [for (i = [0:24]) let (a = 90 - (90 - a0) * i / 24) [width - corner_r + r * cos(a), zc + r * sin(a)]],
        [[width + 1, zc + r * sin(a0)], [width + 1, -1]]
    ));
}

module wrist_rest() {
    difference() {
        rotate([90, 0, 90]) linear_extrude(height = width) outline();
        translate([0, lip + 1, 0]) rotate([90, 0, 0]) linear_extrude(height = lip + 1) case_front();
    }
}

module piece(x0, x1) {
    intersection() {
        wrist_rest();
        translate([x0, -200, -1]) cube([x1 - x0, 300, height + 2]);
    }
}

echo(height = height, metal_top = metal_top, depth_in_front = -toe[0], lip_thickness = stack - clearance,
     nose_height = nose[1], front_angle = front_angle);

if (part == "full")       wrist_rest();
else if (part == "left")  rotate([0, -90, 0]) piece(0, width / 2);
else if (part == "right") rotate([0, 90, 0]) translate([-width, 0, 0]) piece(width / 2, width);
else if (part == "test")  rotate([0, -90, 0]) piece(0, test_len);
else assert(false, "part must be full, left, right or test");
