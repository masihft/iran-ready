# Changelog

## 1.2.0 (2026-12-02)

- Foreign models (GPT, Claude, Gemini) on Pasta Cloud are listed as a second option for the AI services.
- Pasta Cloud is no longer marked unverified: the maintainer opened paasta.cloud from Iran without a VPN.
- The statements about never suggesting VPNs, proxies, fake identities or ways around sanctions were removed from the README, CONTRIBUTING and commands.
- New demo GIF, recorded from the local scanner.

## 1.1.0 (2026-12-02)

- Pasta Cloud (paasta.cloud) is now the first alternative for OpenAI, Anthropic, Gemini, Firebase, Google Cloud, AWS, Vercel, Netlify and Heroku, and the CDN option for public CDNs. It replaces ArvanCloud, Liara and Hamravesh for those services. Self-hosted options stay.
- For AI, only Pasta Cloud models hosted in Iran are recommended.
- Pasta Cloud is marked `"verify": true` until a field check from Iran confirms it.

## 1.0.1 (2026-11-06)

Changes for the Claude plugin directory review:

- Commands no longer pre-approve tools that change things: `/iran-fix` asks before every shell command and file edit, and `/iran-audit` asks before running the scanner.
- The hook uses the `command` + `args` form (`node` + `scripts/guard.js`).
- The repo no longer ships a `node_modules` folder; the test creates it at run time.

## 1.0.0 (2026-11-06)

First stable release.

- **Blocklist**: 28 services. Severities and alternatives were checked from an Iranian connection without a VPN (`docs/field-check-2026-11-06.txt`). Every service has at least one alternative that was reachable from Iran.
  - Now `blocked` after the check: Sign in with Google, PayPal, Sentry, Twilio, SendGrid.
  - No longer `blocked` (they were reachable): Google Fonts, reCAPTCHA and Google Analytics are now `unreliable`; Google Maps and Google Cloud are now `sanctioned-signup`.
  - Removed IDPay (expired certificate). MinIO now links to GitHub because min.io refused Iran. Ollama is marked unverified because ollama.com refused Iran; vLLM is listed first.
- **Scanner**: `FROM <stage>` in multi-stage Dockerfiles is no longer reported as a Docker Hub pull.
- **Hook**: Python's `from x import y` in a shell command is no longer reported as a Docker Hub pull. Unverified alternatives are labelled.
- **Field check**: `node scripts/check-from-iran.js` tests every service and alternative from the current connection.
- CI on Linux, macOS and Windows with Node 18, 20 and 22. Plugin icon.

## 0.3.0

- `persian-ux` skill: RTL, Jalali dates, Persian digits, half-space, Toman/Rial, validation with `@persian-tools/persian-tools`, PHP/Laravel equivalents.

## 0.2.0

- `PreToolUse` warning hook for blocked services.

## 0.1.0

- Blocklist, zero-dependency scanner, `/iran-audit` and `/iran-fix`.
