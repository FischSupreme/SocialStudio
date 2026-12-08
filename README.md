# Social Studio 4.1 — API Settings

One upload is shared across the selected destinations. Publication requests run concurrently; final delivery is not guaranteed until confirmed by the provider. No browser windows or password collection during publishing. Buffer authorization is still required once.


Replace the existing repository files. Keep your Render service and current BASE_URL, STUDIO_PASSWORD, SESSION_SECRET, GEMINI_API_KEY and GEMINI_MODEL variables. Rotate any previously shared API keys.

## One-time setup (account owner)
1. Create a free Buffer account at https://buffer.com/ and open https://publish.buffer.com/. Connect TikTok, Instagram (professional) and Facebook (Page) using + New > Connect a New Channel. Complete any login/2FA on the official provider pages, never in Social Studio.
2. In Buffer settings > API (https://publish.buffer.com/settings/api), create an API key with account/channel read, posts read/write and assets write permissions (and assets read if available). Enter it in Social Studio > API Settings (or optionally in Render as BUFFER_API_KEY). Do not send it to anyone or add to GitHub. If multiple organizations, set BUFFER_ORGANIZATION_ID to the intended organization's ID.
3. On Social Studio click Refresh accounts. Choose destinations, upload MP4, edit copy, confirm and publish. A submitted status is not proof of publication: verify final delivery in Buffer. Title is prepended to Facebook post text (not a separate title field).

This edition uses the official Buffer GraphQL and upload API (https://developers.buffer.com/), not headless login. No Meta developer app needed. No third-party password or verification collection. Connections may require reauthorization; open Buffer and reconnect. Facebook profiles, groups and personal Instagram accounts are not supported for direct publishing here. 100 MB max video, further provider limits apply. Buffer free plan limits apply. Uploaded videos are stored by Buffer; Gemini receives video only after explicit AI confirmation. Account selections and jobs are held in memory and may reset on service restart; do not retry unconfirmed posts without checking Buffer.

Python and JavaScript syntax and mocked flows can be tested locally; actual posting requires an authorized Buffer key and eligible channels.

## API Settings
Enter Buffer and Gemini keys in the password fields, leave Remember keys checked, and save. The backend encrypts them using SESSION_SECRET and stores the ciphertext in an HttpOnly cookie (Secure over HTTPS), not localStorage or GitHub. Browser keys override environment defaults. They expire after 30 days, survive a redeploy with the same SESSION_SECRET, and are cleared by sign-out or cookie deletion. They do not sync across browsers/devices. Unchecking Remember uses a browser-session cookie. Removing a browser key falls back to any configured environment key. Do not change SESSION_SECRET if you want current saved sessions to survive. Saved means stored, not necessarily verified; refresh accounts to test Buffer, and use AI to test Gemini.
