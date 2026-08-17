# Image Consistency Template

Use for product and character consistency at scale.

## Variables
- `{subject_dna}`
- `{style_lock}`
- `{lighting_lock}`
- `{camera_lock}`
- `{scene_variant}`
- `{quality_specs}`

## Prompt
`{subject_dna}` in `{scene_variant}`. Keep identity exact across all generations.  
Style lock: `{style_lock}`.  
Lighting lock: `{lighting_lock}`.  
Camera lock: `{camera_lock}`.  
Output: `{quality_specs}`.

## Negative Constraints
- No identity drift
- No extra limbs or fingers
- No text artifacts
- No plastic skin texture
