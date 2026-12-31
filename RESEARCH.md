# AFS 16 wrist rest research notes

Findings behind `afs16-wrist-rest.scad`, 2026-12-29. Units are mm unless noted.

Confidence: **C** measured by the owner, with calipers, **O** given by the owner, **W** published, **M** measured from the photos or video,
**G** guess or simplification.

## Dimensions used
| Item | Value | From |
|---|---|---|
| Width | 394; each half 197 | O, to match the plexi |
| Width of the case | 406.4 (16.00") | O, W [1] |
| Plexi on the owner's stick | 1.5 | O |
| Metal edge to plexi top | 3.6 | C |
| Metal edge to the top of the bare panel | 2.1 | 3.6 - 1.5 |
| Lip: case front back to the plexi | 8.3 | O: 8.8 with calipers, but the printed lip was about 0.5 too deep |
| Height, foam bottom to plexi top | 64.00 | C |
| Foam bottom to the top of the metal edge | 60.4 | C, from 64.00 - 3.6 |
| Fillet along the inside corner under the lip | 2.75 radius | C |
| Clearance under the lip | 0.2 | G |
| Magnet pockets | 12.3 across, 2.1 deep | O for the magnets, G for the play |
| Depth in front of the case | 61.0 with 1.5 plexi | M, follows from the height |
| Slope | 35.7 degrees from horizontal | M |
| Front face | 80.0 degrees from horizontal (leans back 10.0), 23.0 tall | M |
| Angle between the slope and the front face, inside | 135.7 degrees | from the two above |
| Radius, top edge where the slope meets the flat | 4 | O |
| Radius, bottom front edge | 0.7 | M, rough: 4 px in the photo |

![Sections through the wrist rest and the case](docs/section.png)

The sections show the case as plain blocks, and the version for 1.5 plexi.

## Plexi thickness
Some sticks have no plexi, some 1.5, some 3.0 (O). `plexi` sets the lip height; the foam and the metal edge stay where they are.

| Plexi | Lip top above the metal | Lip thickness | Height |
|---|---|---|---|
| none | 2.1 | 1.9 | 62.5 |
| 1.5 | 3.6 | 3.4 | 64.0 |
| 3.0 | 5.1 | 4.9 | 65.5 |

- Only 1.5 is measured. The others assume the same panel, with its edge in the same place as the plexi's (G).
- The Hori profile scales with the height, so the angles stay the same and the depth changes by about 1.4 each way. Halves for different plexi do not match.

## The case
- **Steel** (O). Newer AFS 16 cases are aluminum (O). That explains the sources: Focus Attack [2] says steel, a shop listing [1] says
  aluminum body with a steel bottom panel. Magnets do not stick to an aluminum front.
- 2.25" (57.15) is the metal box only. The 3.6 of panel and plexi (C) adds to it, and the foam makes up the rest of the 64.00: 3.25.
- **Plexi:** 393 wide (C) on a case of 406.4, so about 6.7 of metal shows at each side. The wrist rest is 394 (O), so centered
  it leaves 6.2 at each side.
- **Front top edge:** rounded, 2.75 radius (C). The fillet under the lip follows it along the whole width. A fillet larger than the case's own
  radius would keep the back from sitting flat.
- **Front:** flat, clean bare steel, nothing on it (O). The recessed panel in the video, with the dime on it, is the left side of the case.

## Magnets
12 x 2.0 neodymium discs (O), glued into pockets in the back, against the front of the case.

| Gap to the steel | One magnet | Four | Six | Eight |
|---|---|---|---|---|
| 0, bare steel | 1.4 kg | 5.6 | 8.4 | 11.2 |
| 0.1, the depth the pocket leaves | 1.1 kg | 4.5 | 6.8 | 9.0 |
| 0.2, with some paint too | 1.0 kg | 3.9 | 5.8 | 7.8 |
| 0.5, a poor fit | 0.7 kg | 2.7 | 4.1 | 5.5 |

- **Where from:** two shops list 1.27 kg [3] and 1.51 kg [4] for an N35 magnet of this size (W); the table starts from their middle. The drop
  with the gap is calculated from the field of a magnetized disc and its mirror image in thick steel. The case is thinner steel, so real
  figures may be lower. The grade of the owner's magnets is not known.
- **What they have to do (G):** not much. The lip rests on the case and carries the weight, about 0.3 kg, and the weight swings the bottom
  toward the case. The magnets resist wrists dragging the rest toward the player, guessed at up to 2 kg, and sideways.
- **Sideways is the weak direction:** magnets hold there only by friction, about a fifth of the pull (G). Four give about 0.8 kg, six 1.2, eight 1.6.
- **Decision: eight, four per half** (O). Four would do with a good fit; eight still pull over 5 kg if the fit is poor.
- **Position:** 38 above the table, on the flat part of the steel, and 22, 73, 124 and 175 from each outer end. High enough to resist a
  pull at the top of the slope, and not so high that the bottom could swing out easily.
- **Not for carrying:** do not lift the stick by the wrist rest. It weighs 9.2 lb (O), and lifting it level would take about 20 magnets just to
  break even (G): they hold sideways only by friction, and the stick's weight pries the top open.

## Joint (G)
- A tapered tenon on the left half, 14 long, in a socket in the right half. Each side leans in by 0.7, so it centers itself.
- 0.10 of play per side, taken up by six ribs that overlap the socket by 0.10. The demo print had 0.15 and 0.05, and was slightly loose (O). Checked by intersecting the two halves: without the ribs nothing
  overlaps, and with them only the ribs do (about 0.5 cubic mm each).
- Walls of 10 around the socket, so it stays clear of the magnet pockets (2.1 deep).
- Both parts print with the joint up, so neither has an overhang to support.

## The video
`IMG_2546.MOV` shows the **left side** of the case, with the front along the right edge of the picture (O). These notes first took that side for the
front, which is why the setback of the plexi came out as 3.7 and the edge radius as 0.5: both were read off the wrong edges.
Read correctly, the plexi ends about 9 from the front (8.8 with calipers) and the top front edge has a radius of 3.65 (2.75 measured).
All case dimensions in the model are the owner's.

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

Product photo: [ArcadeShock.com](https://arcadeshock.com). The red outline is added.

- **One scale for both directions**, so angles and proportions are the Hori's. The Hori's body height (385.6 px) becomes 64.0.
- **The flat strip is the one difference.** On the Hori it is 3.8 deep at this scale, and ends against the metal top panel. Here it has to reach over
  8.3 of case, so it is 8.3 deep. The slope starts at the front of the case: any farther back and it would cut into the lip.
- **The top edge is rounded**, 4 radius, unlike the Hori's: many Hori users complain that it is sharp there (O). The angle is shallow, so the rounded band is only
  about 2.5 wide.
- The two photos from above (`003_...jpg`, `FE4_...jpg`) show the same flat faces and sharp crease. They were compared by eye, not measured.
- **Size against the real Hori (G):** about 13% larger. This assumes that the joystick ball is the usual 35. No published dimensions
  for the Fighting Edge turned up in one search; other Hori sticks' figures do not apply.

Left out: the rubber feet, the small screw hole in the front face, and the seams on the side.

## Sources
1. Shop listing, "16 cases": https://shop.app/products/5140979941510/16-cases (seen only as a search summary; the page would not load)
2. Focus Attack, blank plexi cover for the AFS 16" Noir: https://focusattack.com/blank-plexi-cover-for-allfightsticks-16-noir-panel
3. Radial Magnet, N35 disc 12 x 2, 2.80 lb: https://radialmagnet.com/our-magnets/neodymium-magnet-disk-n35-12mm-x-2mma/ (search summary only)
4. RS Components, Eclipse magnet 12 x 2, 1.51 kg: https://uk.rs-online.com/web/p/neodymium-magnets/8734978 (search summary only)
5. Hori product photos, from ArcadeShock.com: `hori-fighting-edge-profile-view.jpg`, `003_...jpg`, `FE4_...jpg`. The originals are not in the repository.
6. The owner's video of the case: `IMG_2546.MOV`. Not in the repository.
