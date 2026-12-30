# AFS 16 wrist rest research notes

Findings behind `afs16-wrist-rest.scad`, 2026-12-29. Units are mm unless noted.

Confidence: **O** given by the owner, **W** published, **M** measured from the photos or video, **G** guess or simplification.

## Dimensions used
| Item | Value | From |
|---|---|---|
| Width | 406.4 (16") | O, W [1] |
| Height, foam bottom to plexi top | 64.8 (about +/- 0.7) | M |
| Metal edge to plexi top | 3.35 (about +/- 0.2) | M |
| Lip: case front back to the plexi | 3.7 (about +/- 0.7) | M, the least certain figure |
| Clearance under the lip | 0.2 | G |
| Depth in front of the case | 61.9 | M, follows from the height and the lip |
| Slope | 35.75 degrees from horizontal | M |
| Front face | 80 degrees, 23.3 tall | M |
| Flat strip at the top | 3.9 deep | M |
| Radius, bottom front edge | 0.7 | M, rough: 4 px in the photo |

![Section through the wrist rest and the case](docs/section.png)

The section shows the case as plain blocks.

## The case
- **Steel** (O). Newer AFS 16 cases are aluminum (O). That explains the sources: Focus Attack [2] says steel, a shop listing [1] says
  aluminum body with a steel bottom panel. A magnetic wrist rest will not hold on a newer case the same way.
- 2.25" (57.15) is the metal box only. Foam and plexi add to it.
- **Layers in the video (M):** foam about 4.3; metal 57.15; then 3.35 to the top of the plexi, which is a black panel with a clear
  sheet on it. The sheet reads 1.5, the same as Focus Attack's .060" replacement cover [2].
- The front plate is set back behind the lid's edge. How far was not measured. The wrist rest touches the lid's edge.

## Height and lip (M)
- **Scale:** the dime, 17.91 across, 264 to 286 px in the video. Check: the bare metal measures 57.4 against 57.15, 0.4% off.
- **Camera distance:** the video's metadata gives an 83 mm equivalent focal length, so about 290 from the case.
- **Setback of the plexi:** it is behind the front of the case, so its apparent height above the metal changes with the camera's height.

  | Camera level with | Camera above the metal edge | Metal edge to plexi top, apparent |
  |---|---|---|
  | bottom of the foam | -61.5 | about 2.45 |
  | top of the plexi | +3.3 | about 3.35 |
  | above, from the rear corner of the lid | +14 to +17.5 | 3.41 to 3.44 |

  The first two rows give a setback of about 4, the frames from above somewhat less. 3.7 is a compromise.
- **Correction:** the first version was 64.4 high and had no lip. It took the plexi to be flush with the front of the case, which makes it
  look about 0.5 too low in the level frames.

Not corrected: the dime's face is 1.35 nearer the camera than the plate it lies on. The foam may also compress under weight.

## Hori profile (M)
From `hori-fighting-edge-profile-view.jpg`, a square-on side view. Edges found to a fraction of a pixel; the slope and the front face
are straight to within 0.2 px.

| Point | Pixel (x, y) |
|---|---|
| Rear edge of the front trim | 392, 396.8 |
| Top flat meets the slope | 368.9, 396.8 |
| Slope meets the front face | 25.1, 644.0 |
| Front face meets the underside | 0.8, 782.4 |

![Model outline over the Hori photo](docs/profile-overlay.png)

- **One scale for both directions**, so angles and proportions are the Hori's. The Hori's body height (385.6 px) becomes 64.8.
- **The lip copies the Hori too:** its trim butts against the metal top panel. The rear edge of the trim is placed at the plexi, and the space for
  the case is cut out below it. The flat strip (3.9) and the lip (3.7) are nearly the same depth, so the slope starts just ahead of the case.
- The two photos from above (`003_...jpg`, `FE4_...jpg`) show the same flat faces and sharp crease. They were compared by eye, not measured.
- **Size against the real Hori (G):** about 14% larger. This assumes that the joystick ball is the usual 35. No published dimensions
  for the Fighting Edge turned up in one search; other Hori sticks' figures do not apply.

Left out: the rubber feet, the small screw hole in the front face, and the seams on the side.

## Sources
1. Shop listing, "16 cases": https://shop.app/products/5140979941510/16-cases (seen only as a search summary; the page would not load)
2. Focus Attack, blank plexi cover for the AFS 16" Noir: https://focusattack.com/blank-plexi-cover-for-allfightsticks-16-noir-panel
3. The owner's video and Hori photos: `IMG_2546.MOV`, `hori-fighting-edge-profile-view.jpg`, `003_...jpg`, `FE4_...jpg`. Not in the repository.
