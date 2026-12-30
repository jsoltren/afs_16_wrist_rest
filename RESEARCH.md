# AFS 16 wrist rest research notes

Findings behind `afs16-wrist-rest.scad`, 2026-12-29. Units are mm unless noted.

Confidence: **C** measured by the owner with calipers, **O** given by the owner, **W** published, **M** measured from the photos or video,
**G** guess or simplification.

## Dimensions used
| Item | Value | From |
|---|---|---|
| Width | 406.4 (16.00"); each half 203.2 (8.00") | O, W [1] |
| Metal edge to plexi top | 3.6 | C |
| Lip: case front back to the plexi | 8.8 | C |
| Height, foam bottom to plexi top | 64.00 | C |
| Foam bottom to the top of the metal edge | 60.4 | C, from 64.00 - 3.6 |
| Fillet along the inside corner under the lip | 0.5 radius | M, an estimate |
| Clearance under the lip | 0.2 | G |
| Depth in front of the case | 61.0 | M, follows from the height |
| Slope | 35.7 degrees from horizontal | M |
| Front face | 80.0 degrees from horizontal (leans back 10.0), 23.0 tall | M |
| Angle between the slope and the front face, inside | 135.7 degrees | from the two above |
| Radius, bottom front edge | 0.7 | M, rough: 4 px in the photo |

![Sections through the wrist rest and the case](docs/section.png)

The sections show the case as plain blocks.

## The case
- **Steel** (O). Newer AFS 16 cases are aluminum (O). That explains the sources: Focus Attack [2] says steel, a shop listing [1] says
  aluminum body with a steel bottom panel. Magnets do not stick to an aluminum front.
- 2.25" (57.15) is the metal box only. The 3.6 of panel and plexi (C) adds to it, and the foam makes up the rest of the 64.00: 3.25.
- **Plexi:** 393 wide (C) on a case of 406.4, so about 6.7 of metal shows at each side. The wrist rest is as wide as the case.
- **Front top edge (M):** the lid ends there in a flat cut edge about 1.5 tall. A bright line along its top suggests a rounding of
  0.3 to 0.5. The fillet under the lip, along the whole width, uses 0.5. A fillet larger than the case's own radius would keep
  the back from sitting flat.
- The front plate is set back behind the lid's edge. How far was not measured. The wrist rest touches the lid's edge.

## Measuring from the video (M)
Only the fillet radius still comes from the video. Scale: the dime, 17.91 across, about 264 px. The bare metal then measures 57.4 against 57.15.

The calipers replaced the other figures, and show how far to trust the video:

| Item | Video | Calipers |
|---|---|---|
| Foam bottom to the metal edge | 61.45 | 60.4 |
| Metal edge to plexi top | 3.35 | 3.6 |
| Case front to the plexi | 3.7 | 8.8 |

- The setback was worked out from how the plexi's apparent height changed as the camera moved. The camera's height and distance were
  estimates, and evidently wrong. Do not use the video for anything behind the front of the case.
- The foam read about 4.3 thick, against 3.25. Why is not known.

Not corrected: the dime's face is 1.35 nearer the camera than the plate it lies on.

## Hori profile (M)
From `hori-fighting-edge-profile-view.jpg`, a square-on side view. Edges found to a fraction of a pixel; the slope and the front face
are straight to within 0.2 px.

| Point | Pixel (x, y) |
|---|---|
| Rear edge of the front trim | 392, 396.8 |
| Top flat meets the slope | 368.9, 396.8 |
| Slope meets the front face | 25.1, 644.0 |
| Front face meets the underside | 0.8, 782.4 |

![Hori outline over the photo](docs/profile-overlay.png)

- **One scale for both directions**, so angles and proportions are the Hori's. The Hori's body height (385.6 px) becomes 64.0.
- **The flat strip is the one difference.** On the Hori it is 3.8 deep at this scale, and ends against the metal top panel. Here it has to reach over
  8.8 of case, so it is 8.8 deep. The slope starts at the front of the case: any farther back and it would cut into the lip.
- The two photos from above (`003_...jpg`, `FE4_...jpg`) show the same flat faces and sharp crease. They were compared by eye, not measured.
- **Size against the real Hori (G):** about 13% larger. This assumes that the joystick ball is the usual 35. No published dimensions
  for the Fighting Edge turned up in one search; other Hori sticks' figures do not apply.

Left out: the rubber feet, the small screw hole in the front face, and the seams on the side.

## Sources
1. Shop listing, "16 cases": https://shop.app/products/5140979941510/16-cases (seen only as a search summary; the page would not load)
2. Focus Attack, blank plexi cover for the AFS 16" Noir: https://focusattack.com/blank-plexi-cover-for-allfightsticks-16-noir-panel
3. The owner's video and Hori photos: `IMG_2546.MOV`, `hori-fighting-edge-profile-view.jpg`, `003_...jpg`, `FE4_...jpg`. Not in the repository.
