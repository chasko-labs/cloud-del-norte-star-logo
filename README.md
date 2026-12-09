# Cloud Del Norte Star Logo — Clean Transparent Asset

Contributor rules and the command list: [CONTRIBUTING.md](CONTRIBUTING.md).

## what this is

production-ready transparent PNG of the CDN star logo, derived from the canonical VTracer SVG via geometry-preserving fill-remap. silhouette is byte-faithful to the 353-path canonical source; only the 336 banded fills are collapsed into clean color roles

## source

canonical mark: `cloud-del-norte-website/lib/brand/logo.svg` (VTracer 0.6.12 trace, 353 paths, 336 unique hex fills)

## recipe: geometry-preserving fill-remap

1. parse all 353 `<path>` elements from canonical SVG
2. strip `<defs>` (glow filters) and `<style>` (animation CSS)
3. strip `filter`, `style`, `class` attributes from all elements
4. compute per-path brightness: `0.299*R + 0.587*G + 0.114*B`
5. remap fills into 5 clean color roles by brightness bucket:

| brightness range | target color | role                    |
| ---------------- | ------------ | ----------------------- |
| 230+             | `#ffffff`    | white outline, sparkles |
| 195–229          | `#d7c7ee`    | lavender transition     |
| 80–194           | `#9060f0`    | violet accents, bulbs   |
| 50–79            | `#5a1f8a`    | purple lattice          |
| 0–49             | `#2a0e5c`    | deep purple core        |

6. render via `rsvg-convert -w 1024 -h 1024` to PNG-24 with alpha

## files

```
src/cdn-star-logo-clean.svg    — remapped SVG (353 paths preserved)
renders/cdn-star-logo-clean-1024.png — 1024x1024 PNG-24 sRGB transparent
scripts/render.sh              — re-render from SVG
scripts/publish.sh             — upload to S3 dev preview
```

## brand canon reference

- light mark for dark grounds (navy `#00002a` or deep purple backgrounds)
- white OUTLINE 5-point star, slight CCW tilt, right-top point higher
- HOLLOW interior crossed by purple LATTICE radiating from center sparkle
- 5 violet tip-diamonds capping outer points, each with white sparkle
- 12 violet bulbs along the arms

## what this is NOT

- not a from-scratch redraw (those drift off canon)
- not a re-export of the original (banding is structural in the trace)
- not the animated/glowing version (filters stripped for clean static asset)
