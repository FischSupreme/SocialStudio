# Social Studio 4 — hosted parallel publishing

One upload is shared across the selected destinations. Publication requests run concurrently; final delivery is not guaranteed until confirmed by the provider. No browser windows or password collection during publishing. Buffer authorization is still required once.


Replace the existing repository files. Keep your Render service and current BASE_URL, STUDIO_PASSWORD, SESSION_SECRET, GEMINI_API_KEY and GEMINI_MODEL variables. Rotate any previously shared API keys.

## One-time setup (account owner)
1. Create a free Buffer account at https://buffer.com/ and open https://publish.buffer.com/. Connect TikTok, Instagram (professional) and Facebook (Page) using + New > Connect a New Channel. Complete any login/2FA on the official provider pages, never in Social Studio.
2. In Buffer settings > API (https://publish.buffer.com/settings/api), create an API key with account/channel read, posts read/write and assets write permissions (and assets read if available). Store it in the Render environment as BUFFER_API_KEY. Do not send it to anyone or add to GitHub. If multiple organizations, set BUFFER_ORGANIZATION_ID to the intended organization's ID.
3. Redeploy. On Social Studio click Refresh accounts. Choose destinations, upload MP4, edit copy, confirm and publish. A submitted status is not proof of publication: verify final delivery in Buffer. Title is prepended to Facebook post text (not a separate title field).

This edition uses the official Buffer GraphQL and upload API (https://developers.buffer.com/), not headless login. No Meta developer app needed. No third-party password or verification collection. Connections may require reauthorization; open Buffer and reconnect. Facebook profiles, groups and personal Instagram accounts are not supported for direct publishing here. 100 MB max video, further provider limits apply. Buffer free plan limits apply. Uploaded videos are stored by Buffer; Gemini receives video only after explicit AI confirmation. Account selections and jobs are held in memory and may reset on service restart; do not retry unconfirmed posts without checking Buffer.

Python and JavaScript syntax and mocked flows can be tested locally; actual posting requires an authorized Buffer key and eligible channels.
