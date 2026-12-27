# 2027: In Motion

A free, no-build static web app for routine consistency and real progress tracking.

## Included
- Daily check-in: planned / done / partial / skipped tasks
- Separate creative and life progress notes
- Weekly view and completion percentage
- Return-to-routine modes for urgent work, travel and low-energy days
- Editable weekly plan
- JSON export/import backup
- Local browser storage; no account, subscription, analytics or paid API

## Run locally
Open `index.html` in a browser. For installable/offline PWA features, serve it over HTTPS.

## Free hosting with GitHub Pages
1. Create a free GitHub account and a new public repository (for example `2027-in-motion`).
2. Upload `index.html`, `manifest.webmanifest`, and `sw.js` to the repository root.
3. In repository Settings → Pages, choose Deploy from a branch, select `main` and `/ (root)`.
4. Open the generated HTTPS URL on your iPhone in Safari → Share → Add to Home Screen.

## Data note
Entries live in localStorage in that browser on that device. They do not automatically sync between devices or browsers. Use Settings & backup → Export backup regularly. Import the JSON file to restore it elsewhere. Clearing browser site data can erase local entries.

## Customisation
The default weekly plan is editable in the app. The first version intentionally avoids a paid backend and keeps the daily update lightweight.
