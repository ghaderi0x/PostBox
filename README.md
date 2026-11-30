<p align="center">
  <img src="assets/branding/banner.svg" alt="PostBox: a fast, private HTTP API client" width="100%">
</p>

<p align="center">
  <a href="https://github.com/ghaderi0x/PostBox/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/ghaderi0x/PostBox?style=for-the-badge&color=FF6A3D&labelColor=1B1611"></a>
  <a href="https://github.com/ghaderi0x/PostBox/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/ghaderi0x/PostBox/ci.yml?style=for-the-badge&label=CI&labelColor=1B1611"></a>
  <a href="https://github.com/ghaderi0x/PostBox/releases"><img alt="Downloads" src="https://img.shields.io/github/downloads/ghaderi0x/PostBox/total?style=for-the-badge&color=FF6A3D&labelColor=1B1611"></a>
  <a href="LICENSE"><img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-FF6A3D?style=for-the-badge&labelColor=1B1611"></a>
</p>

<h3 align="center">Send requests. Inspect responses. Keep everything on your device.</h3>

<p align="center">
  PostBox is a free, open-source API client for <b>Windows, macOS, Linux and Android</b>.<br>
  No account. No cloud. No telemetry. Just a fast tool that respects your data.
</p>

<p align="center">
  <b>English</b> · <a href="README.fa.md">فارسی</a>
</p>

<p align="center">
  <a href="#-download"><b>⬇ Download</b></a> &nbsp;·&nbsp;
  <a href="#-why-people-switch">Why PostBox</a> &nbsp;·&nbsp;
  <a href="#-features">Features</a> &nbsp;·&nbsp;
  <a href="#-faq">FAQ</a> &nbsp;·&nbsp;
  <a href="DEVELOPERS.md">For developers →</a>
</p>

<p align="center">
  <img src="docs/media/demo.gif" alt="PostBox in action" width="880">
</p>

<p align="center">
  <img src="docs/screenshots/hero-desktop-dark.png" alt="PostBox on desktop, dark theme" width="880">
</p>

---

## 🧡 Why people switch

<table>
<tr>
<td width="33%" valign="top">

### 🔒 Private by default
Collections, history, cookies and environments live in a database **on your machine**. Passwords and tokens go to the system keychain, are masked on screen and are left out of exports unless you ask.

</td>
<td width="33%" valign="top">

### ⚡ Fast with huge responses
A native app, not a web view. Big JSON and HTML responses use a virtualised viewer, so a 10&nbsp;MB payload scrolls instead of freezing.

</td>
<td width="33%" valign="top">

### 🌍 One app, every screen
The same app on desktop and phone, with layouts made for each. Full **English and Persian** interface with right-to-left layout and Persian digits.

</td>
</tr>
</table>

---

## 📸 A look inside

<table>
<tr>
<td width="50%"><img src="docs/screenshots/response-inspector.png" alt="Response inspector with JSON tree and timing waterfall"><br><sub><b>Response inspector</b>: pretty, raw, diff, JSON tree, timing waterfall</sub></td>
<td width="50%"><img src="docs/screenshots/desktop-light-fa.png" alt="Persian right-to-left interface, light theme"><br><sub><b>Persian & RTL</b>: a real right-to-left layout, not a mirrored afterthought</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/runner.png" alt="Collection runner with results chart"><br><sub><b>Collection runner</b>: iterations, parallel runs, CSV/JSON data files</sub></td>
<td width="50%"><img src="docs/screenshots/insights.png" alt="Insights page with latency and outcome charts"><br><sub><b>Insights</b>: latency, outcomes and slowest endpoints from your history</sub></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/command-palette.png" alt="Command palette"><br><sub><b>Command palette</b> (<kbd>Ctrl</kbd>+<kbd>K</kbd>): jump to anything</sub></td>
<td width="50%"><img src="docs/screenshots/themes.png" alt="Six themes"><br><sub><b>Six themes</b> including high contrast, plus your own accent colour</sub></td>
</tr>
</table>

<p align="center">
  <img src="docs/screenshots/phone-request.png" alt="Request on Android" width="22%">
  &nbsp;
  <img src="docs/screenshots/phone-response.png" alt="Response on Android" width="22%">
  &nbsp;
  <img src="docs/screenshots/phone-menu.png" alt="Menu on Android" width="22%">
  &nbsp;
  <img src="docs/screenshots/html-preview.png" alt="HTML response preview" width="22%">
</p>
<p align="center"><sub>Built for the phone too: test an API from the sofa, share a cURL command straight into PostBox.</sub></p>

---

## ✨ Features

<table>
<tr>
<td width="50%" valign="top">

**Send anything**
- Every HTTP method, params and headers with on/off switches
- JSON, text, form, multipart, binary file and GraphQL bodies
- Server-Sent Events and WebSocket
- HTTP/2, cookie jar, redirect control, timeouts, proxy
- Custom CA and client certificates (mTLS)

**Sign in your way**
- Basic, Bearer, API key
- OAuth 2.0 Authorization Code with PKCE and refresh
- Auth and headers inherited from folder or collection

**Stay organised**
- Collections, folders, favourites, templates and search
- Several workspaces, each with its own database
- Draggable tabs, restored after a restart

</td>
<td width="50%" valign="top">

**Understand responses**
- Pretty, raw and diff views, JSON tree with copy-JSONPath
- Status, time, size, headers, cookies and a timing timeline
- HTML responses shown as a safe, browser-like page
- Save to file, copy as cURL

**Test and automate**
- Assertions on status, headers, body, JSONPath and duration
- Variables at every level: global, collection, folder, request, environment
- Chain requests, run whole collections, iterate over CSV/JSON data
- A small built-in script language (sandboxed) for pre/post scripts
- Markdown and JSON reports

**Bring your work**
- Import cURL, Postman, OpenAPI JSON and PostBox files
- Export cURL, Postman and PostBox

</td>
</tr>
</table>

Six themes · custom accent · compact or comfortable density · text scaling · reduced motion · rebindable keyboard shortcuts.

---

## 📦 Download

Grab the latest build from **[GitHub Releases](https://github.com/ghaderi0x/PostBox/releases/latest)**. Every release ships a `SHA256SUMS.txt` so you can verify the file.

| Platform | File | Notes |
|---|---|---|
| 🪟 **Windows** 10 / 11 | `PostBox-<version>-windows-setup.exe` | Installer. Not signed yet, so SmartScreen may warn: choose *More info → Run anyway*. |
| 🍎 **macOS** | `PostBox-<version>-macos.dmg` | Drag to *Applications*. Not notarised yet: on first launch right-click → *Open*. |
| 🐧 **Linux** (Debian / Ubuntu) | `postbox_<version>_amd64.deb` | `sudo apt install ./postbox_<version>_amd64.deb` |
| 🐧 **Linux** (any) | `PostBox-<version>-x86_64.AppImage` | `chmod +x PostBox-*.AppImage && ./PostBox-*.AppImage` |
| 🤖 **Android** | `PostBox-<version>.apk` | Also on **Myket** and **Cafe Bazaar**. |

> **Linux:** install a keyring service (GNOME Keyring or KWallet) so PostBox can store secrets between sessions. Without one, secrets stay in memory and the app tells you so.

### Updates
PostBox asks GitHub for the newest release when it starts and shows the release notes with **Update now**, **Later** and **Skip this version**. Downloads are checked against the release's SHA-256 file and refused if the check fails. You can switch the check off in **Settings → About**; it is the only connection PostBox makes that you did not ask for.

---

## 🚀 Your first request in 30 seconds

1. Open PostBox and pick a theme and language in the short tour (add the sample collection if you want something to click on).
2. Type a URL, press <kbd>Ctrl</kbd>+<kbd>Enter</kbd>.
3. Press <kbd>Ctrl</kbd>+<kbd>S</kbd> to save it into a collection. Done.

Coming from Postman? Open **Import**, drop in your collection file, check the preview, import.

---

## ⌨️ Shortcuts (desktop)

| Action | Shortcut | Action | Shortcut |
|---|---|---|---|
| Send request | <kbd>Ctrl</kbd>+<kbd>Enter</kbd> | New tab | <kbd>Ctrl</kbd>+<kbd>T</kbd> |
| Save | <kbd>Ctrl</kbd>+<kbd>S</kbd> | Close tab | <kbd>Ctrl</kbd>+<kbd>W</kbd> |
| Command palette | <kbd>Ctrl</kbd>+<kbd>K</kbd> | Next / previous tab | <kbd>Ctrl</kbd>+<kbd>PgDn</kbd> / <kbd>PgUp</kbd> |

Everything is rebindable in **Settings → Keyboard**.

---

## ❓ FAQ

<details>
<summary><b>Does PostBox send my data anywhere?</b></summary>

No. There is no account, sync server or analytics. PostBox talks only to the servers you put in your requests, to OAuth providers you configure, and (optionally) to GitHub to look for updates. See the [privacy policy](docs/PRIVACY_POLICY.md).
</details>

<details>
<summary><b>Is it safe to import a collection from someone else?</b></summary>

Yes, that is designed in. Imports are previewed first, scripts inside imported files are **never** imported or run, and local file paths inside imported files are **dropped** so a collection cannot make PostBox upload files from your disk.
</details>

<details>
<summary><b>Where is my data stored?</b></summary>

In your user profile, in one SQLite file per workspace. Secrets are in the operating system keystore. The database file itself is not encrypted, so rely on disk encryption for shared machines. **Settings → Data and privacy → Clear local data** removes everything.
</details>

<details>
<summary><b>What is not supported?</b></summary>

HTTP/3, gRPC, audio/video preview and JSON-schema validation. OAuth 2.0 covers Authorization Code with PKCE only. HTTP/2 is opt-in.
</details>

<details>
<summary><b>Can I use my Postman scripts?</b></summary>

Not directly. PostBox runs its own small, sandboxed [script language](docs/SCRIPTING.md) instead of embedding JavaScript, so scripts must be rewritten. Everything else in a Postman collection imports.
</details>

---

## 🤝 Contribute & support

Found a bug or have an idea? [Open an issue](https://github.com/ghaderi0x/PostBox/issues). Want to see how it is built, or send a pull request? Start with the **[developer guide](DEVELOPERS.md)** and [CONTRIBUTING.md](CONTRIBUTING.md). Security problems: see [SECURITY.md](SECURITY.md).

If PostBox saves you time, a ⭐ on the repository helps other people find it.

<p align="center">
  <sub>MIT © Uniqueone · Made by <a href="https://github.com/ghaderi0x"><b>A.M Ghaderi</b></a> · Third-party notices: <a href="docs/THIRD_PARTY_NOTICES.md">docs/THIRD_PARTY_NOTICES.md</a></sub>
</p>
