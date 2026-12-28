# DhikrTube

DhikrTube is a Chrome-compatible WebExtension for YouTube. It mutes and skips
video ads, hides ad placements, and can show an optional Dhikr overlay during
video ads.

## Install locally

The repository root is already an unpacked Chrome extension. No build step is
required.

1. Clone or download this repository.
2. Open `chrome://extensions` in Chrome, or the equivalent extensions page in
   Brave, Edge, Opera, or Vivaldi.
3. Enable **Developer mode**.
4. Click **Load unpacked**.
5. Select the cloned `DhikrTube` folder.
6. Open or refresh YouTube.

## Repository structure

```text
DhikrTube/
├── manifest.json             # Extension manifest
├── src/                      # Extension code and assets
│   ├── content.js
│   ├── page-skipper.js
│   ├── popup.html
│   ├── popup.css
│   ├── popup.js
│   ├── logo.svg
│   ├── fonts/                # Bundled Tajawal font files and license
│   └── icons/
├── .gitignore
└── README.md
```

Edit files inside `src/` for normal feature and bug-fix work. Update
`manifest.json` only when the extension configuration changes.

## Change the logo

Replace `src/logo.svg` and regenerate the PNG files in `src/icons/` at the
desired sizes before reloading the extension in the browser.

The extension bundles the Tajawal font locally, so the popup and YouTube
overlay use it without requiring an internet connection.

## Permissions and privacy

DhikrTube uses only the `storage` permission and runs its content scripts on
YouTube pages. Settings and custom Dhikr stay in the browser's local extension
storage. The extension does not collect or transmit user data.
