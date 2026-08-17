# Skills Hub (Claude Way)

This repo stores Higgsfield prompt skills as Markdown skill packs.

## Included Packs
- `skills/vendor/beshuaxian/` - Seedance 2.0 style-focused skills
- `skills/vendor/higgsfield-ai/` - Official Higgsfield skills
- `skills/vendor/osidemedia/` - Advanced model/camera/pipeline prompting

## Quick Use In Claude
Reference a skill file directly in prompts, for example:
- `skills/vendor/beshuaxian/skills/01-cinematic/SKILL.md`
- `skills/vendor/higgsfield-ai/higgsfield-generate/SKILL.md`
- `skills/vendor/osidemedia/skills/higgsfield-seedance/SKILL.md`

## Recommended Local Install (Optional)
To expose these packs as local Claude skills, symlink them into `~/.claude/skills`:

```bash
bash scripts/install-claude-skills.sh
```

This keeps this repository as the source of truth while making skills available globally.
