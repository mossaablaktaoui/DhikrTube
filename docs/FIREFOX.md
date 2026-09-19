# Firefox notes

DhikrTube uses one shared source tree. Firefox-specific configuration is stored in:

```text
manifests/firefox.json
```

## Requirements

- Firefox 128 or newer.
- The extension requests only `storage` and access to its declared YouTube content-script pages.
- It does not collect or transmit user data.

## Test locally

Build Firefox first:

```bash
./scripts/build.sh firefox
```

Then:

1. Open `about:debugging#/runtime/this-firefox`.
2. Click **Load Temporary Add-on**.
3. Select `dist/firefox/manifest.json`.
4. Open or refresh YouTube.

Temporary add-ons disappear after Firefox restarts.

## Publishing on Firefox Add-ons (AMO)

Upload:

```text
dist/DhikrTube-Firefox-1.1.0.zip
```

The Firefox add-on ID is:

```text
dhikrtube@lakbarmajyat
```

Keep this ID unchanged after publishing because Firefox uses it to identify updates of the same extension.
