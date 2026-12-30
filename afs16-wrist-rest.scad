// Wrist rest for the AllFightSticks 16" case, using the Hori Fighting Edge front profile.
// The top goes over the front metal edge of the case and butts against the plexiglass.
// Units: mm.  X = width of the stick, Y = depth (0 = front of the case, + = over the case), Z = height.

part = "full";         // [full, half, test]  half and test stand on end, ready to print

width     = 16 * 25.4; // 16.00", the full width of the case; a half is 8.00"
height    = 64.0;      // bottom of the foam pad to the top of the plexi (calipers)
stack     = 3.6;       // top of the metal edge to the top of the plexi (calipers)
lip       = 8.8;       // front of the case back to the edge of the plexi (calipers)
edge_r    = 0.5;       // fillet along the inside corner under the lip = radius of the case's front top edge
                       // (estimated from the video; do not make it larger than the case's own radius)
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

// Side view of the space the case needs. Its front top edge is rounded, which fillets the inside corner under the lip.
module case_space() {
    z = metal_top + clearance;
    polygon(concat(
        [[0, -1]],
        [for (i = [0:12]) let (a = 180 - 90 * i / 12) [edge_r + edge_r * cos(a), z - edge_r + edge_r * sin(a)]],
        [[lip + 1, z], [lip + 1, -1]]
    ));
}

module piece(length) {
    linear_extrude(height = length) difference() { outline(); case_space(); }
}

echo(height = height, metal_top = metal_top, depth_in_front = -toe[0], lip_thickness = stack - clearance,
     nose_height = nose[1], front_angle = front_angle,
     slope_angle = atan2(height - nose[1], -nose[0]));

if (part == "full")      rotate([90, 0, 90]) piece(width);
else if (part == "half") piece(width / 2);
else if (part == "test") piece(test_len);
else assert(false, "part must be full, half or test");
