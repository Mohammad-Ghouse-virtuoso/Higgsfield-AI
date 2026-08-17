# Higgsfield Production Workflow

This repository is configured for Claude-driven image and video generation on Higgsfield.

## Primary Stack
- Browser automation: Playwright MCP
- Image generation default: Nano Banana 2
- Video generation default: Seedance 2.0

## Project Paths
- Images: `images/YYYY-MM-DD/`
- Videos: `videos/YYYY-MM-DD/`
- References: `reference/`
- Session recovery: `SESSION-RESUME.md`
- Prompt templates: `prompts/`
- Skill packs: `skills/`

## Default Image Settings
- Model: `nano_banana_2`
- Aspect ratio: `9:16`
- Count: `8`
- Quality: `2K`
- Extra free generations: `OFF`

## Default Video Settings
- Model: `seedance_2_0`
- Aspect ratio: `9:16`
- Duration: `8s`
- Resolution: `720p`
- Reference image: `OFF` unless explicitly requested

## Critical Prompt-Field Reset
Always clear prompt editor with JavaScript before typing a new prompt.

### Image Page Clear Snippet
```js
const editor = document.querySelector('[id="hf:tour-image-prompt"] [contenteditable]') ||
  document.querySelector('[contenteditable="true"]');
if (editor) {
  editor.innerHTML = '<p><br></p>';
  editor.dispatchEvent(new Event('input', { bubbles: true }));
}
```

### Video Page Clear Snippet
```js
const editor = document.querySelector('[id="hf:tour-video-prompt"] [contenteditable]') ||
  document.querySelector('[contenteditable="true"]');
if (editor) {
  editor.innerHTML = '<p><br></p>';
  editor.dispatchEvent(new Event('input', { bubbles: true }));
}
```

## Image Workflow
1. Open `https://higgsfield.ai/image/nano_banana_2`.
2. Confirm settings exactly.
3. For each prompt:
   - Run image clear snippet.
   - Screenshot to confirm empty prompt bar.
   - Type prompt slowly.
   - Click Generate.
   - Run image clear snippet again.
   - Wait for completion.
4. Save all outputs to `images/YYYY-MM-DD/`.
5. Rename using: `[keyword]-[index].png`.

## Video Workflow
1. Open `https://higgsfield.ai/create/video`.
2. Confirm model is Seedance 2.0 and settings match defaults.
3. For each prompt:
   - If reference image is needed, upload from `reference/` first.
   - Run video clear snippet.
   - Screenshot to confirm empty prompt bar.
   - Type prompt slowly.
   - Click Generate.
   - Run video clear snippet again.
   - Poll every 15s for download button.
   - Wait up to 180s before recovery actions.
   - Download and move file to `videos/YYYY-MM-DD/`.
4. Rename using: `[keyword]-[index].mp4`.

## Batch Rules
- Never generate before settings confirmation.
- Never start next item before current download is saved.
- If a session crashes, read `SESSION-RESUME.md` and continue from `Next`.
- Keep prompt structure strict: identity, style, camera, action, output specs.

## Skill Sources In This Repo
- `skills/vendor/beshuaxian/` (Seedance style skill collection)
- `skills/vendor/higgsfield-ai/` (official Higgsfield skills)
- `skills/vendor/osidemedia/` (advanced prompt engineering system)

## Safety And Secrets
- Never commit API keys, cookies, auth tokens, or tokenized URLs.
- Use environment variables for credentials.
