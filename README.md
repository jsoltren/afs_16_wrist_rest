# Wrist rest for the AllFightSticks 16" case

A wrist rest with the front profile of the Hori Fighting Edge, as wide as the case. The top goes over the front metal edge and butts
against the plexiglass, level with it. The bottom is level with the foam pad. **Nothing has been test-printed yet.**
Where the numbers come from is in [RESEARCH.md](RESEARCH.md).

![Section through the wrist rest and the case](docs/section.png)

| File | What it is |
|---|---|
| `afs16-wrist-rest.stl` | the whole wrist rest: 406.4 wide, 65.6 deep with the lip, 64.8 high (mm) |
| `afs16-wrist-rest-half.stl` | half the width; print two for a 256 mm bed |
| `fit-test.stl` | a 15 mm slice, to check the fit first |
| `afs16-wrist-rest.scad` | parametric source |

There are no magnet holes. The case is steel; newer AFS 16 cases are aluminum, and magnets do not stick to that.

## 1. Check the fit
The three case measurements were read from a video, so print `fit-test.stl` first (24 minutes, 15 g) and hold it against the case on a table.
Or measure with calipers.

| If | Change | Now |
|---|---|---|
| the top is above or below the plexi | `height`: foam bottom to plexi top | 64.8 |
| the lip hits the metal, or there is a gap under it | `stack`: metal edge to plexi top | 3.35 |
| the lip hits the plexi before the back touches the case, or stops short of it | `lip`: case front to plexi edge | 3.7 |

Then export again with your numbers, or edit them at the top of the `.scad`:

    openscad -o fit-test.stl -D width=15 -D height=64.8 -D stack=3.35 -D lip=3.7 afs16-wrist-rest.scad

The profile keeps the Hori's proportions at any height. Keep `lip` under about 4.5: beyond the flat strip it gets thin at the front.

## 2. Export
    openscad -o afs16-wrist-rest.stl afs16-wrist-rest.scad
    openscad -o afs16-wrist-rest-half.stl -D width=203.2 afs16-wrist-rest.scad

## 3. Print
For a Bambu X1C, print `afs16-wrist-rest-half.stl` twice: the full width does not fit the bed, not even diagonally.

**Stand each half on its end**, with "Lay on Face". Then the lip needs no supports and the slope has no stair-steps. It is tall, so add a brim.
Lying on its bottom, the lip would be an overhang.

Estimates from Bambu Studio 2.9.2: 0.20mm Standard, 0.4 mm nozzle, Bambu PLA Basic, 15% infill, no supports, standing on end.

| Part | Time | Plastic |
|---|---|---|
| half, each | 2.6 h | 147 g |
| fit test | 24 min | 15 g |

For the magnets, add walls or infill around the holes: the default is 2 walls and 15% infill.

## 4. Join and fit
1. Glue the halves end to end on a flat surface, with the backs against a straightedge. The ends that were on the bed are the flattest;
   to join those two, print one half standing on its other end.
2. Set the wrist rest in front of the case, with the lip over the metal edge and against the plexi.
