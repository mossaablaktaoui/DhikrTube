# DhikrTube

DhikrTube is one cross-browser WebExtension codebase for YouTube.
The Chromium and Firefox builds share the same source files; only their manifests differ.

## Repository structure

```text
DhikrTube/
├── manifest.json             # Direct-load Chromium manifest
├── src/                     # Shared extension code
│   ├── content.js
│   ├── page-skipper.js
│   ├── popup.html
│   ├── popup.css
│   ├── popup.js
│   ├── logo.svg
│   └── icons/
├── manifests/
│   ├── chromium.json        # Chrome, Brave, Edge, Opera, Vivaldi
│   └── firefox.json         # Firefox 128+
├── scripts/
│   ├── build.sh
│   └── generate-icons.sh
├── docs/
│   └── FIREFOX.md
├── .gitignore
└── README.md
```

## Development

Edit files only inside `src/` for normal feature and bug-fix work.
Do not keep separate copies of `content.js`, `popup.js`, etc. for each browser.

Only edit a file in `manifests/` when the browser configuration itself needs to change.

## Quick install in Chromium browsers

The repository root is directly loadable as an unpacked extension in Chrome,
Brave, Edge, Opera, and Vivaldi:

1. Clone or download this repository.
2. Open the browser's extensions page (`chrome://extensions` in Chrome).
3. Enable **Developer mode**.
4. Click **Load unpacked**.
5. Select the cloned `DhikrTube` folder itself.

The root `manifest.json` points to the shared files in `src/`, so no build step
is required for local Chromium testing.

## Build both browsers

From the repository root:

```bash
./scripts/build.sh
```

This creates:

```text
dist/
├── chromium/
├── firefox/
├── DhikrTube-Chromium-1.1.0.zip
└── DhikrTube-Firefox-1.1.0.zip
```

You can also build one browser:

```bash
./scripts/build.sh chromium
./scripts/build.sh firefox
```

`dist/` is generated and is ignored by Git.

## Change the logo

Replace:

```text
src/logo.svg
```

Then regenerate the PNG browser icons:

```bash
./scripts/generate-icons.sh
```

On Arch Linux, install ImageMagick if needed:

```bash
sudo pacman -S imagemagick
```

Then rebuild the browser packages.

## Test Chromium

1. Run `./scripts/build.sh chromium`.
2. Open `chrome://extensions` (or the equivalent page in Brave/Edge).
3. Enable Developer mode.
4. Choose **Load unpacked**.
5. Select `dist/chromium`.
6. Refresh YouTube.

## Test Firefox

1. Run `./scripts/build.sh firefox`.
2. Open `about:debugging#/runtime/this-firefox`.
3. Click **Load Temporary Add-on**.
4. Select `dist/firefox/manifest.json`.
5. Refresh YouTube.

Firefox requires version 128 or newer for the current Auto-Skip implementation.
See `docs/FIREFOX.md` for Firefox-specific notes.

## Publishing

Use these generated ZIP files:

- Chromium stores: `dist/DhikrTube-Chromium-1.1.0.zip`
- Firefox Add-ons: `dist/DhikrTube-Firefox-1.1.0.zip`

When the extension version changes, update the version in **both** manifest files before building.

## Permissions and privacy

DhikrTube uses only `storage` and runs its content scripts on YouTube pages.
Settings and custom Dhikr stay in the browser's local extension storage.
The extension does not collect or transmit user data.
