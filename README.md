# Nestmate

Nestmate is a mobile-first progressive web app for discovering verified flats, PGs, and hostels near you.

## Run locally

Because this app uses a service worker, serve this folder over HTTP instead of opening `index.html` directly:

```powershell
python -m http.server 8080
```

Then open <http://localhost:8080>.

## Configuration

The app starts in demo mode. To connect production services, update the `CFG` object near the top of `index.html` with the Clerk publishable key, Supabase URL, Supabase publishable key, and optional contact details. Do not commit private or service-role keys.

For production, apply `SUPABASE_SECURITY_PATCH.sql` after the base schema. It rounds listing coordinates in the database, including existing rows. Static hosting cannot safely substitute deployment-time environment variables into this single-file app, so only publishable client values belong in `index.html`.

## Included

- Responsive mobile-first UI with light and dark themes
- Listings, profiles, saved preferences, messaging, reporting, and verification flows
- Progressive Web App manifest and offline shell

## Install on a phone

Open the live app at https://ayan8528.github.io/Nestmate/.

- Android: open it in Chrome, then choose **Install app** or **Add to Home screen**.
- iPhone: open it in Safari, tap **Share**, then choose **Add to Home Screen**.

The installed app uses the same live authentication, listings, messaging, photo upload, and location features as the browser version. Camera and location prompts are requested only when those features are used.
- Netlify headers and redirects configuration
