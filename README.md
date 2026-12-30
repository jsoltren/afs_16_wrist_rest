# Wrist rest for the AllFightSticks 16" case

A wrist rest with the front profile of the Hori Fighting Edge, as wide as the case. The top goes over the front metal edge and butts
against the plexiglass, level with it. The bottom is level with the foam pad. **Nothing has been test-printed yet.**
Where the numbers come from is in [RESEARCH.md](RESEARCH.md).

![Section through the wrist rest and the case](docs/section.png)

| File | What it is |
|---|---|
| `afs16-wrist-rest.stl` | the whole wrist rest: 16.00" (406.4) wide, 69.8 deep with the lip, 64.0 high (mm) |
| `afs16-wrist-rest-half.stl` | half the width, 8.00" (203.2), for a 256 mm bed: print two. It stands on end, ready to print |
| `fit-test.stl` | a 15 mm slice, to check the fit first |
| `afs16-wrist-rest.scad` | parametric source |

There are no magnet holes. The case is steel; newer AFS 16 cases are aluminum, and magnets do not stick to that.

## 1. Check the fit
The height, the lip depth and the plexi's height above the metal are caliper measurements. The radius of the case's front top edge is only
estimated from a video, so print `fit-test.stl` first (24 minutes, 15 g). Hold it against the front of the case, both standing on a table.

| If | Change | Now |
|---|---|---|
| the top is above or below the plexi | `height`: foam bottom to plexi top | 64.0 |
| the lip rests on the metal and lifts the bottom off the table, or the gap under it is large | `stack`: metal edge to plexi top | 3.6 |
| the lip hits the plexi before the back touches the case, or stops short of it | `lip`: case front to plexi edge | 8.8 |
| the back does not sit flat because the inside corner catches on the metal edge | `edge_r`: fillet under the lip, smaller | 0.5 |
| the case's edge is visibly rounder than the fillet | `edge_r`, up to the radius of the case's edge | 0.5 |

Then export again with your numbers, or edit them at the top of the `.scad`:

    openscad -o fit-test.stl -D 'part="test"' -D height=64.0 afs16-wrist-rest.scad

The profile keeps the Hori's proportions at any height.

## 2. Export
    openscad -o afs16-wrist-rest.stl afs16-wrist-rest.scad
    openscad -o afs16-wrist-rest-half.stl -D 'part="half"' afs16-wrist-rest.scad

## 3. Print
For a Bambu X1C, print `afs16-wrist-rest-half.stl` twice: the full width does not fit the bed, not even diagonally.

**Print it the way the STL stands**, on its end. Then the lip needs no supports and the slope has no stair-steps.
It is tall, so add a brim. The two halves are identical and either end can be the joint.

Estimates from Bambu Studio 2.9.2: 0.20mm Standard, 0.4 mm nozzle, Bambu PLA Basic, 15% infill, no supports.

| Part | Time | Plastic |
|---|---|---|
| half, each | 2.5 h | 145 g |
| fit test | 24 min | 15 g |

For the magnets, add walls or infill around the holes: the default is 2 walls and 15% infill.

## 4. Join and fit
1. Glue the halves end to end on a flat surface, with the backs against a straightedge. Sand the joint ends flat first if they need it.
2. Set the wrist rest in front of the case, with the lip over the metal edge and against the plexi.
