# PossOnto GitHub Pages Site

This folder is the static GitHub Pages site for PossOnto.

## Publish

Push this repository to GitHub, then enable Pages:

1. Repository Settings -> Pages.
2. Source: GitHub Actions.
3. Push to `main` or `master`, or manually run the workflow:
   `.github/workflows/pages.yml`.

The workflow deploys the `docs/` directory.

## Replace QA Screenshot Panels

The homepage keeps eight screenshot-style screenshot panels. Put real screenshots
under `docs/assets/` with these filenames and the page will auto-replace the
screenshot panel:

- `docs/assets/qa-input-ports.png`
- `docs/assets/qa-no-db-power.png`
- `docs/assets/qa-off-topic-sky.png`
- `docs/assets/qa-relation-gate.png`
- `docs/assets/qa-cd-player-flywheel.png`
- `docs/assets/qa-turntable-boundary.png`
- `docs/assets/qa-pmi-visual-evidence.png`
- `docs/assets/qa-audit-trail.png`

If a screenshot is missing, the page keeps the built-in screenshot panel.

## Local Preview

```bash
docs/preview.sh
```

Then open:

```text
http://127.0.0.1:8799
```
