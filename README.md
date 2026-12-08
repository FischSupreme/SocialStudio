# Social Studio 2.1

A private, single-workspace video publishing dashboard. Responsive HTML/CSS/JavaScript, Flask backend, Gemini video analysis, and real Meta API requests. TikTok is a **manual Studio handoff**, not automatic posting.

## Deploy online using GitHub and Render

1. Extract this ZIP. Create a **private** GitHub repository and upload the contents (not the enclosing folder). Include `render.yaml`, `app.py`, `index.html`, `requirements.txt`, `.gitignore` and this README. Never upload a filled `.env`.
2. Visit https://dashboard.render.com/ and choose **New > Blueprint**. Connect GitHub and select the repository. Review the free service plan, limitations, and any costs before deploying. An adult account owner should configure the service and developer accounts.
3. Fill the requested secret environment variables in Render, not in the HTML. Use a unique workspace password of at least 16 characters. The Blueprint generates the session secret. Revoke any Gemini key previously shared and use a fresh one. The password is a private workspace login, not an API key.
4. Deploy and open the HTTPS Render URL. `BASE_URL` defaults to Render's external URL; if you use a custom domain, set it to the full HTTPS origin (no path). On Render, the service requires a password and a generated session secret. The dashboard is served from the same origin as the API, so there is no cross-origin token handling.
5. Configure the OAuth apps below using your actual HTTPS service URL. In Render's Environment settings, add optional variables as needed, then redeploy.
6. Share the service URL and the workspace password privately with your mom. She signs in, connects her own accounts, and can upload and edit posts. No Gemini key is entered in the dashboard.

**GitHub Pages is static hosting:** it cannot run Flask or protect secrets. If you open `index.html` on GitHub Pages, the layout is visible in preview mode, but account connections, AI and publication are unavailable. Use the Render service URL for the working app. GitHub is the source repository; Render hosts both frontend and backend.

## Remember me (new in 2.1)

The login form now has a checked-by-default **Remember me for 30 days** checkbox. On a private device, leave it checked to stay signed in after closing the browser. Uncheck it for a browser-session-only cookie. All logins expire at most 30 days after sign-in. Signing out or clearing cookies ends the login on that browser. Existing users must sign in once after upgrading. Keep your existing `SESSION_SECRET` and other Render settings unchanged. Remember me preserves the workspace login, not provider connections; social media accounts may still need to be reconnected after server restarts.

## Developer setup (one time)

- Gemini: create a fresh key at https://aistudio.google.com/apikey, set `GEMINI_API_KEY` in Render. `GEMINI_MODEL` must be a video-capable model enabled for your account; change it if the default is unavailable. The AI uploads the selected MP4 to Gemini after confirmation, asks for JSON title/caption/description/hashtags and attempts to delete the provider file afterward. Review suggestions before posting. Video analysis may incur usage charges.
- Meta: create an app at https://developers.facebook.com/apps/. Configure Facebook Login for Business and add your service URL followed by `/callback/meta` as the exact redirect URI. Set `META_APP_ID`, `META_APP_SECRET`, and optionally `META_CONFIG_ID` (the Business Login configuration ID). The configuration must authorize `pages_show_list`, `pages_read_engagement`, `pages_manage_posts`, `instagram_basic`, `instagram_content_publish`. Use a Graph API version supported by your app (`META_VERSION`). App review, business verification, app roles and appropriate Page permissions may be required. Facebook publishing is to Pages (Reels), not personal profiles. Instagram requires a professional account linked to a manageable Facebook Page, with resumable upload support. Connecting either Meta platform discovers both eligible accounts.
- TikTok: optional Login Kit identity connection only. Register your HTTPS callback `/callback/tiktok`, add `TIKTOK_CLIENT_KEY` and `TIKTOK_CLIENT_SECRET` to the hosting environment, and authorize `user.info.basic`. The Studio handoff is available without identity login. TikTok Direct Post guidelines exclude private/team-only uploader tools; use TikTok Studio to select the MP4 and complete publication. No fake posting or status claims.

## Run locally on Windows

Extract and double-click `START.bat` (Python 3.11+). The launcher creates `.env` from `.env.example` and installs dependencies. Edit `.env` with the developer credentials and restart. Local OAuth callbacks may be rejected by providers that require HTTPS. Local mode is loopback-only. Hosted mode is recommended for OAuth.

## Important operational limits

- One private workspace, one server process; account tokens, selected accounts and job statuses are in memory. Reconnect after restarts, redeploys or free-service sleeping. Do not use multiple workers. This is not a multi-tenant application.
- Free hosting may sleep, limit resources or terminate long video uploads/AI requests. The app accepts MP4 up to 500 MB in its UI; provider and hosting limits may be lower. Prefer short H.264/AAC vertical MP4s; production use may require a paid instance and a persistent encrypted token store/job queue.
- Real external publishing is not tested against live credentials or approved developer apps. Account setup is required. Job status distinguishes confirmed publication, accepted/unconfirmed, manual handoff and errors. Check the destination before retrying.
- Temporary uploads are deleted after processing; provider-side retention is governed by provider policies. The app does not persist tokens on disk. All authorized workspace sessions share the same account connections; do not share the password publicly. Set strong secrets and revoke access at the providers when needed.
