# Higgsfield Credit-Efficient Prompt Template

Use this as your default briefing format to get precise output with short prompts.

## 1) Idea Brief (fill this first)
- Goal: `{what this asset should achieve}`
- Format: `{image | image-to-video | video}`
- Model target: `{gpt_image_2 | seedance_2_0 | other}`
- Duration (video): `{8-10s}`
- Aspect ratio: `{9:16 | 16:9 | 1:1}`
- Resolution: `{720p for tests | 1080p for finals}`
- Reference asset: `{path or none}`
- Must keep: `{identity, product details, color, logo rules}`
- Must avoid: `{nsfw, gore, text overlays, jitter, deformation}`

## 2) Shot Plan (video)
Use 3-shot structure for low-credit iterations.
- Shot 1 (0-2s): `{hook framing + subject action}`
- Shot 2 (2-6s): `{main motion + camera move}`
- Shot 3 (6-8/10s): `{hero close or wide + brand finish}`

## 3) Motion + Camera + Audio Controls
- Motion style: `{smooth|aggressive|minimal}`
- Camera path: `{dolly-in, orbit-left, tilt-up, lock-off ending}`
- Camera speed: `{slow start, medium middle, hold end}`
- Lens feel: `{35mm cinematic | 85mm product}`
- Audio tone: `{no music | ambient city | subtle cinematic pulse}`
- SFX focus: `{engine tone, wind, footsteps, none}`

## 4) Final Prompt (short, structured)
`{subject}` in `{environment}`. Keep `{must_keep}` exactly consistent.  
Camera: `{camera path}` with `{camera speed}` and `{lens feel}`.  
Motion: `{motion style}`, no jitter, no warping.  
Audio: `{audio tone}` with `{sfx focus}`.  
Style: `{look keywords}`.  
Output: `{duration}`, `{aspect_ratio}`, `{resolution}`.  
Negative constraints: `{must avoid}`.

---

## Copy-Paste Minimal Examples

### A) AP Watch Professional Image (low token)
Premium AP-style chronograph on black stone pedestal, controlled studio rim light, ultra-clean charcoal background, crisp dial details, luxury Swiss ad aesthetic, no people, no text, no UGC, 9:16, high quality.

### B) Car Video (8s, low token)
Red supercar in coastal city at sunset, smooth cinematic commercial style. Camera dolly-in then orbit-left, realistic reflections, tasteful motion blur, clean hero ending frame. No crash, no violence, no text, no jitter. 8s, 9:16, 720p.

---

## Credit Optimization Rules
- Test at `720p`, `8s`, `std` mode first.
- Use one reference media at a time for cleaner control.
- Change only one variable per retry (camera OR motion OR style).
- Keep prompts under ~70 words for iteration rounds.
- Move to higher resolution only after composition and motion are approved.
