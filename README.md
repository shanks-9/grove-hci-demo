# Grove — HCI interactive prototype

Live demo: https://shanks-9.github.io/grove-hci-demo/

GitHub Pages serves the root HTML, CSS, JavaScript, and assets. Supabase project **Grove** in organization **HCI** serves seven fictional activity records through its REST API.

## Data and privacy

- No wearable is connected. All activity and the recent comparison range are illustrative.
- Reflections and preferences stay in browser localStorage (`grove-reference-v2`). No cloud account or reflection sync is implemented.
- `grove_demo_activity` has row-level security enabled. Visitors may SELECT sample rows, but cannot insert, update, delete, or truncate them.
- The client contains only a publishable API key. Never add a service-role key or database password to this repository.
- If the API fails, takes more than six seconds, or returns invalid records, the built-in sample week remains usable. About this demo shows the current data source.
- Reminder settings do not send notifications. Forest motion respects reduced-motion preferences.

## Run locally

Use any static HTTP server, for example `python -m http.server 8000`, then open localhost:8000.
No build step or package installation is required.

## Deployment

Push frontend changes to `main`. GitHub Pages deploys the repository root.
The Supabase database is managed separately; the repository is not linked to automatic Supabase migrations.
