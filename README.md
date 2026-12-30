# Wrist rest for the AllFightSticks 16" case

A wrist rest with the front profile of the Hori Fighting Edge, as wide as the case. The top goes over the front metal edge and butts
against the plexiglass, level with it. The bottom is level with the foam pad. **Nothing has been test-printed yet.**
Where the numbers come from is in [RESEARCH.md](RESEARCH.md).

![Section through the wrist rest and the case](docs/section.png)

| File | What it is |
|---|---|
| `afs16-wrist-rest.stl` | the whole wrist rest: 406.4 wide, 69.8 deep with the lip, 64.0 high (mm) |
| `afs16-wrist-rest-left.stl`, `-right.stl` | the two halves, for a 256 mm bed. They stand on their outer ends, ready to print |
| `fit-test.stl` | the last 15 mm of the left end, with the corner fillet, to check the fit first |
| `afs16-wrist-rest.scad` | parametric source |

There are no magnet holes. The case is steel; newer AFS 16 cases are aluminum, and magnets do not stick to that.

## 1. Check the fit
The height, the lip depth and the plexi's height above the metal are caliper measurements. The corner radius is still from a video, so print `fit-test.stl` first (24 minutes, 15 g). Hold it against the left end of the case, both standing on a table.

| If | Change | Now |
|---|---|---|
| the top is above or below the plexi | `height`: foam bottom to plexi top | 64.0 |
| the lip rests on the metal and lifts the bottom off the table, or the gap under it is large | `stack`: metal edge to plexi top | 3.6 |
| the lip hits the plexi before the back touches the case, or stops short of it | `lip`: case front to plexi edge | 8.8 |
| the lip rocks on the case's rounded corner, or leaves a gap there | `corner_r`: outside radius of the corner | 3.65 |

Then export again with your numbers, or edit them at the top of the `.scad`:

    openscad -o fit-test.stl -D 'part="test"' -D height=64.0 afs16-wrist-rest.scad

The profile keeps the Hori's proportions at any height.

## 2. Export
    openscad -o afs16-wrist-rest.stl afs16-wrist-rest.scad
    openscad -o afs16-wrist-rest-left.stl -D 'part="left"' afs16-wrist-rest.scad
    openscad -o afs16-wrist-rest-right.stl -D 'part="right"' afs16-wrist-rest.scad

## 3. Print
For a Bambu X1C, print the left and the right half: the full width does not fit the bed, not even diagonally.

**Print them the way the STLs stand**, outer end down. Then the lip and its fillet need no supports and the slope has no stair-steps.
They are tall, so add a brim.

Estimates from Bambu Studio 2.9.2: 0.20mm Standard, 0.4 mm nozzle, Bambu PLA Basic, 15% infill, no supports.

| Part | Time | Plastic |
|---|---|---|
| half, each | 2.6 h | 146 g |
| fit test | 24 min | 15 g |

For the magnets, add walls or infill around the holes: the default is 2 walls and 15% infill.

## 4. Join and fit
1. Glue the halves together at the ends that were on top in the printer, on a flat surface and with the backs against a straightedge.
   Sand those ends flat first if they need it.
2. Set the wrist rest in front of the case, with the lip over the metal edge and against the plexi.
