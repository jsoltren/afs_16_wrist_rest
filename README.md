# Wrist rest for the AllFightSticks 16" case

A wrist rest with the front profile of the Hori Fighting Edge, 394 mm wide to match the plexi. The top goes over the front metal edge and butts
against the plexiglass, level with it. There is a version for each plexi: none, 1.5 mm and 3.0 mm. The bottom is level with the foam pad. It comes in two halves that plug together, and magnets hold it to
the steel front of the case. **One demo has been printed**; the joint and the lip were adjusted from it, and that version has not been printed yet. Where the numbers come from is in [RESEARCH.md](RESEARCH.md).

![Section through the wrist rest and the case](docs/section.png)
![The two halves](docs/halves.png)

**Pick the folder for your plexi.** Use both halves from the same folder: the profiles differ, so halves from different folders do not match.

| Your plexi | Folder | Lip top above the metal edge | Height |
|---|---|---|---|
| none | `plexi-0/` | 2.1 mm | 62.5 mm |
| 1.5 mm | `plexi-1.5/` | 3.6 mm | 64.0 mm |
| 3.0 mm | `plexi-3.0/` | 5.1 mm | 65.5 mm |

The 1.5 mm version comes from measurements. The other two are calculated from it.

| File in each folder (names end in the plexi thickness) | What it is |
|---|---|
| `afs16-wrist-rest-left-*.stl` | left half, 197 mm wide plus a 14 mm tenon |
| `afs16-wrist-rest-right-*.stl` | right half, 197 mm wide, with the socket |
| `fit-test-*.stl` | two short slices with the tenon, the socket and one magnet pocket, to check every fit first |
| `afs16-wrist-rest-*.stl` | one piece, 394 mm wide, for a printer that can take it |

`afs16-wrist-rest.scad` is the parametric source.

Left and right are as seen by the player.

**Also needed:** 8 neodymium magnets, 12 mm across and 2.0 mm thick, and glue (epoxy or super glue). Newer AFS 16 cases are aluminum:
magnets do not stick to those.

## 1. Print the fit test
`fit-test-*.stl` takes 45 minutes and 29 g. Check three things:

| Check | If not | Change | Now |
|---|---|---|---|
| **Joint:** pushes together by hand, faces touching, no wobble | will not close | `joint_play`, larger | 0.10 |
| | loose or wobbles | `joint_play`, smaller | 0.10 |
| **Magnet:** drops in and sits just below the surface | too tight | `pocket_play`, larger | 0.3 |
| | sticks out | `pocket_sink`, larger | 0.1 |
| **Case:** top level with the plexi | too high or low | `plexi`: your thickness, any value | 1.5 |
| lip clears the metal, bottom on the table | lip rests on the metal | `metal_top`: foam bottom to metal edge, larger | 60.4 |
| lip meets the plexi as the back meets the case | hits first, or stops short | `lip`: smaller if it hits first, larger if it stops short | 8.3 |
| back sits flat against the steel | inside corner catches | `edge_r`: fillet under the lip, smaller | 2.75 |

Change the numbers at the top of the `.scad`, then export again.

The top edge under the wrist has a 4 mm radius. For a softer edge, raise `crest_r`: 10 gives a rounded band about 6 mm wide.

## 2. Export
    for p in 0 1.5 3.0; do
      mkdir -p plexi-$p
      openscad -o plexi-$p/afs16-wrist-rest-left-$p.stl -D 'part="left"' -D plexi=$p afs16-wrist-rest.scad
      openscad -o plexi-$p/afs16-wrist-rest-right-$p.stl -D 'part="right"' -D plexi=$p afs16-wrist-rest.scad
      openscad -o plexi-$p/fit-test-$p.stl -D 'part="test"' -D plexi=$p afs16-wrist-rest.scad
      openscad -o plexi-$p/afs16-wrist-rest-$p.stl -D plexi=$p afs16-wrist-rest.scad
    done

For another thickness, set `plexi` to it.

`part="clash"` exports only what overlaps when the halves are together. It should be six slivers, the ribs.

## 3. Print the halves
**Print them the way the STLs stand**, joint end up. Nothing needs supports, and the slope has no stair-steps. They are tall, so add a brim.

Estimates from Bambu Studio 2.9.2 for a Bambu X1C: 0.20mm Standard, 0.4 mm nozzle, Bambu PLA Basic, 15% infill, no supports.
Made for the first version, whose halves were 6 mm wider, with 1.5 mm plexi. The current ones should take slightly less.

| Part | Time | Plastic |
|---|---|---|
| left | 2.7 h | 149 g |
| right | 2.6 h | 145 g |
| fit test | 45 min | 29 g |

## 4. Put it together
1. Glue a magnet into each pocket and let it set. The pull of the case is outward, so the glue does the holding. Which way the poles face
   does not matter against steel. Keep the magnets apart while the glue is wet.
2. Push the halves together. Small ribs on the tenon crush slightly and take up the play. The joint is meant to hold without glue;
   for a permanent one, put a thin coat on the tenon and press the halves together on a flat surface.
3. Hook the lip over the metal edge and let the magnets pull the back against the case.

Do not lift the stick by the wrist rest: eight magnets do not hold its 9.2 lb.

## License
- **Models and documents** (the STLs, `docs/`, README and RESEARCH): CC BY 4.0, see `LICENSE`.
- **Code** (`afs16-wrist-rest.scad`): MIT, see `LICENSE-CODE`.
- **Not covered:** the Hori product photo in `docs/profile-overlay.png`, from [ArcadeShock.com](https://arcadeshock.com). Hori, Fighting Edge and AllFightSticks are names of their
  owners. This project is not connected with or endorsed by them.
