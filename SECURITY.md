# Security Policy

## Reporting a vulnerability

Please report security problems **privately**: use GitHub's
[**Report a vulnerability**](https://github.com/ghaderi0x/PostBox/security/advisories/new)
form (Security tab of this repository). Do not open a public issue.

Include the PostBox version, platform, steps to reproduce and the impact. You
will get an acknowledgement as soon as possible, and credit in the release notes
if you want it.

Supported version: the latest release.

## Design in one page

| Area | Behaviour |
|---|---|
| Network | TLS validation is on by default. "Allow invalid certificates" is a global opt-in behind a confirmation, with a permanent warning while on. Redirects follow an explicit policy and drop `Authorization`, `Cookie` and `Proxy-Authorization` across origins. No automatic retries. Request and response sizes are bounded. |
| Secrets | Passwords, tokens, API keys, OAuth tokens and secret variables live in the OS keystore, never in the database, logs or default exports. Masked in previews. Without a keystore (Linux without a keyring) they stay in memory and the UI says so. |
| Imports | Previewed, size-capped (10 MB), never run scripts, **never accept local file paths** (file fields are imported switched off). |
| Scripts | Sandboxed interpreter with step, time and size limits; no file, network or process access; secret variables read as `null`. |
| HTML responses | Static renderer: no JavaScript, iframes or plugins; network images blocked until allowed; links open after confirmation. |
| OAuth 2.0 | Authorization Code + PKCE (S256), random `state`, https endpoints (http only for localhost). |
| Updates | Optional check against this repository's releases; installers must match the release's `SHA256SUMS.txt` or they are refused. |
| Android | `allowBackup` is off. |

## Known limits

- The SQLite database is **not encrypted**; use OS disk encryption on shared machines.
- Cookies are stored in plain text in that database (masked in the UI, never exported).
- No public-suffix list for cookies.
- Windows and macOS installers are not code-signed yet.
- Deleting a workspace leaves its keystore entries until **Clear local data**.

More detail: [DEVELOPERS.md](DEVELOPERS.md#4-security-model).
