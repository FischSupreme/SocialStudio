# Social Studio — Direct Browser edition (local only)

No Buffer or Meta developer application. This is **not** a hosted headless publishing service. It opens official sites in a visible, dedicated local Chromium browser. Account owners enter their own credentials and verification codes only on the official websites. Browser sessions may persist locally; platforms may request login again. No password or OTP collection, no verification bypass, no automatic final publication.

## Setup
1. On the Windows computer used by the account owner, extract this ZIP and double-click START.bat. Python must be installed. First launch installs dependencies and Chromium.
2. Optional AI: the installer edits the private `.env` file and adds a NEW Gemini key. Never commit `.env` to GitHub. The previous shared key should be revoked. Restart the app. The dashboard never asks the user for a Gemini key.
3. Open each platform in Social Studio, sign in on its actual website, then click Refresh accounts. Browser opened is not proof of authentication.
4. Drop the MP4, pick platforms, optionally generate copy, then click Prepare selected posts. Each official composer opens. If an unambiguous video input and labeled caption field are available, the helper attempts to fill them. Otherwise upload/paste manually. Review and publish using the official website. No automatic retries or final submit.

The app listens only on 127.0.0.1:8765. Do not deploy this edition to Render or GitHub Pages; it deliberately refuses hosted mode. GitHub can store the source only. The local browser profile contains private session data; never share it. Delete the SocialStudio/browser folder in your local application data only after closing all helper browser windows if you want to clear its saved sessions.

Live platform UI and Gemini calls are not tested. Platform interfaces and automation policies can change; some may not permit automated browser interaction. Use official authorized publishing integrations for reliable unattended publishing. If upload preparation fails, use the official page directly. 100 MB MP4 limit.
