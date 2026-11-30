<p align="center">
  <img src="assets/branding/logo_256.png" alt="PostBox" width="96">
</p>

<h1 align="center">PostBox: engineering notes</h1>

<p align="center">
  How a local-first, cross-platform API client was designed and built with Flutter,<br>
  the problems that turned out to be hard, and how they were solved.
</p>

<p align="center">
  <a href="README.md">← Back to the product page</a>
</p>

---

## At a glance

| | |
|---|---|
| **What** | A desktop + mobile HTTP API client (think Postman/Insomnia/Bruno) that stores everything locally |
| **Platforms** | Windows, macOS, Linux, Android from one Dart codebase |
| **Stack** | Flutter 3.35, Dart 3.9, `flutter_bloc` (Cubit), SQLite via `package:sqlite3`, `dart:io`, pure-Dart `http2` |
| **Size** | ≈ 31k lines of Dart in `lib/`, ≈ 7k lines of tests (300+ test cases), 13 runtime packages |
| **Interesting parts** | Own HTTP engine (manual redirects, cookie jar, HTTP/2, mTLS) · own sandboxed scripting language · own code editor · secret vault · OAuth 2.0 PKCE on 4 platforms · full RTL/Persian UI · tag-driven release pipeline with a verifying in-app updater |
| **Constraints I set** | No account, no backend, no telemetry; secrets never in the database; imported files can never execute code or read local files |

---

## 1. Architecture

```mermaid
flowchart TB
  subgraph UI["ui/ : widgets and pages (desktop + phone layouts)"]
    Pages["Workspace · Sidebar · Inspector · Runner · Settings"]
    Editor["Custom code editor"]
  end
  subgraph App["Application layer : Cubits"]
    WS["WorkspaceCubit<br/>tabs · send · streams"]
    COL["CollectionsCubit"]
    ENV["EnvironmentsCubit"]
    HIS["HistoryCubit"]
    RUN["RunnerCubit"]
    SET["SettingsCubit"]
  end
  subgraph Domain["Domain : plain Dart, no Flutter imports"]
    RB["RequestBuilder<br/>variables · inheritance · auth"]
    ASSERT["Assertions · JSONPath · line diff"]
    SCRIPT["Script lexer · parser · interpreter"]
    IMPORT["cURL · Postman · OpenAPI · PostBox"]
  end
  subgraph Data["Data / platform"]
    ENG["HttpEngine<br/>IoHttpEngine · HTTP/2 · cookie jar"]
    DB[("SQLite<br/>one file per workspace")]
    VAULT["SecretVault → OS keystore"]
    FILES["FileService · share intent · updater"]
  end
  Pages --> WS & COL & ENV & HIS & RUN & SET
  Editor --> Pages
  WS --> RB --> ENG
  WS --> ASSERT & SCRIPT
  COL & ENV & HIS --> DB
  COL & ENV --> VAULT
  IMPORT --> COL
```

**Rules that keep it maintainable**

- `AppServices` is the *only* place that wires concrete classes. Everything else receives dependencies through constructors, so every layer is testable with fakes or an in-memory database.
- The domain layer (request building, assertions, scripting, importers, cookie jar) has **no Flutter imports**. It runs under plain `dart test` and is where most of the 300+ tests live.
- State classes are immutable; every change emits a new instance. Cubits receive each other explicitly (`WorkspaceCubit` gets `CollectionsCubit`, `EnvironmentsCubit`, `HistoryCubit`), no service locator.
- Repositories sit behind interfaces, so moving the data layer (to Drift or to an isolate) would not touch cubits or UI.

```
lib/
  app/        composition root and MaterialApp
  core/       design tokens and themes, redaction, logging, Jalali dates, platform helpers
  features/   http · requests · collections · environments · history · workspace · runner
              auth (OAuth) · streaming (SSE/WebSocket) · scripting · testing · import_export
              persistence · secrets · settings · update
  l10n/       hand-written English and Persian tables
  ui/         pages and widgets; ui/editor is the custom editor
test/         unit, integration (real SQLite, real local servers) and widget tests
```

### Life of a request

```mermaid
sequenceDiagram
  participant U as User
  participant W as WorkspaceCubit
  participant R as RequestBuilder
  participant S as Script runner
  participant E as HttpEngine
  participant H as History
  U->>W: Send
  W->>R: resolve variables + inherited auth/headers (collection → folder → request)
  W->>S: pre-request scripts (outermost first)
  R->>E: HttpRequestSpec (URL, body, TLS, limits)
  loop each redirect hop
    E->>E: cookies for this host · redirect policy · strip credentials across origins
  end
  E-->>W: HttpResult (body, headers, timings, certificate)
  W->>W: extractions + assertions
  W->>S: post-response scripts (innermost first)
  W->>H: store entry (query values and body omitted by default)
```

Variable precedence, lowest to highest: global → collection → folder → request → active environment → runtime values. The environment deliberately beats the whole collection tree, so one collection can run against several environments.

---

## 2. Key decisions and trade-offs

| Decision | Why | What it cost |
|---|---|---|
| **`dart:io` `HttpClient` behind an `HttpEngine` interface** | Full control over TLS, proxy, cancellation and streaming; the engine can be faked in tests | Had to implement redirects, cookies and timings myself (see below) |
| **`package:sqlite3` instead of Drift** | Drift needs `build_runner` code generation; a thin repository layer over SQLite with `PRAGMA user_version` migrations is simpler to reason about and reverse | Hand-written SQL; synchronous calls (fine: the data is small) |
| **One SQLite file per workspace** | Deleting, exporting or backing up a workspace is a file operation; no cross-workspace leaks | Settings and secrets are shared across workspaces |
| **Own scripting language, not an embedded JS engine** | A JS engine adds a native dependency on four platforms and a large attack surface | Users must rewrite Postman scripts |
| **Own code editor** | Needed JSON validation with line/column, `{{variable}}` highlighting, correct RTL text and a virtualised read-only mode, none of which a stock `TextField` gives | Much more code to test (see limits below) |
| **Hand-written localisation** | No `gen_l10n` step; a test enforces identical keys *and* placeholders in English and Persian | Slightly more boilerplate |
| **Cubit, not full Bloc** | Request/response state is simple and event classes would only add ceremony | Less built-in event tracing |

---

## 3. Challenges and how they were solved

### 3.1 Huge responses freeze a Flutter UI
**Problem.** A single `Text`/`TextField` holding a multi-megabyte JSON body lays out the whole string and stalls the frame.
**Solution.** Read-only responses use `LinesView`, a virtualised line viewer; the editable editor degrades on purpose: highlighting stops above 300k characters, the line-number gutter hides above 5,000 lines, and wrapped-line measurement stops above 3,000. Response size is also bounded in the engine (10 MB default, truncation is marked in the UI).
**Result.** Large payloads scroll; the limits are explicit and documented instead of the app hanging.

### 3.2 An HTTP engine you can trust with credentials
**Problem.** The default client follows redirects automatically and would forward `Authorization` or `Cookie` to a different origin.
**Solution.** Redirects are followed by hand with an explicit policy (never / same origin / always). `Authorization`, `Cookie` and `Proxy-Authorization` are dropped when a hop crosses origins, and the cookie jar is evaluated per hop and per host. Requests are never retried silently. TLS validation is on by default; the "allow invalid certificates" switch sits behind a confirmation and a permanent warning banner.
**Found by tests:** a cookie `Domain` attribute could suffix-match an IP address. Fixed, with a regression test.

### 3.3 HTTP/2 without native code
**Problem.** `dart:io` speaks HTTP/1.1 only.
**Solution.** An opt-in HTTP/2 path using the pure-Dart `http2` package over a `SecureSocket` with ALPN `h2`; if the server does not select `h2` the request transparently falls back to HTTP/1.1 on a new connection. Timings are recorded per phase and shown as a waterfall.
**Limits, stated openly:** one connection per request, no server push, no multiplexing across requests, https without proxy only. HTTP/3 is out of scope (no QUIC in `dart:io`).

### 3.4 Scripts without a security hole
**Problem.** Pre/post-request scripts are a killer feature, but running arbitrary code from imported collections is how API clients get exploited.
**Solution.** **PostBox Script**: a hand-written lexer, parser and tree-walking interpreter with hard budgets (50,000 steps, 2 s wall clock, 1M-character strings, 10k-item lists). No `while`, no functions, no I/O, no network, no `eval`; loops run over existing lists only, so a script cannot spin forever, and the budgets are the second line of defence. Secret variables read as `null`. **Scripts inside imported files are dropped and reported, never run.**
**Result.** Useful (signing, chaining, assertions) and small enough to audit. Documented in [`docs/SCRIPTING.md`](docs/SCRIPTING.md).

### 3.5 Secrets that never touch the database
**Problem.** Tokens, passwords and "secret" variables must not end up in SQLite, logs or exports, yet Linux machines without a keyring exist.
**Solution.** `SecretVault` splits every model into a non-secret half (database/export) and a secret half (`flutter_secure_storage`). `GracefulSecretStore` degrades to in-memory storage when the keystore is unavailable and the UI says so instead of crashing. A central `Redactor` masks sensitive headers, URL query values and free text in previews and logs.
**Known gap:** deleting a workspace leaves its keystore entries until "Clear local data".

### 3.6 Imported files are hostile input
**Problem.** A crafted Postman collection or pasted cURL command can say `type: file, src: ~/.ssh/id_rsa`; pressing Send would upload it.
**Solution.** Importers (Postman, cURL, PostBox files) never accept local paths: a file field is kept, switched **off**, emptied, and the preview says so; the user picks the file again. Scripts are dropped, size is capped at 10 MB, nothing is imported or run without a click, and drag-and-drop or Android *share* content only goes to the preview. Multipart uploads are size-checked *before* reading a file, so a huge file cannot exhaust memory.
Covered by regression tests in `import_export_test.dart` and `curl_test.dart`.

### 3.7 OAuth 2.0 PKCE on four platforms
**Problem.** Desktop and Android receive the redirect differently.
**Solution.** Authorization Code + PKCE (S256) with a random `state`; a loopback server on `127.0.0.1:<random port>` on desktop, a custom scheme (`com.uniqueone.postbox:/oauth2redirect`) via `app_links` on Android. The `RedirectReceiver` interface makes the flow testable against fake servers. Stray requests without a `code` or `error` (probes, favicon fetches) cannot end a login, a mismatched `state` is rejected *before* any token request, and endpoints must be https (http only for localhost).

### 3.8 A real right-to-left, Persian-first UI
**Problem.** Mirroring a layout is not enough: numbers, code, caret movement and line numbers all misbehave in RTL.
**Solution.** Persian digits come from a bundled `PostBoxDigits` font (a 10-glyph set derived from Vazirmatn, placed first in the font stack) so every number in normal UI shows Persian shapes while URLs, JSON and code stay Latin. A Jalali (Solar Hijri) date algorithm is implemented and checked against known dates. JSON in the editor is always LTR; plain text follows its first strong character. A layout bug where line numbers overflowed in RTL was fixed and covered by a Persian smoke test with 1.4× text scale.

### 3.9 SQLite correctness
Migrations are append-only and transactional, tracked by `PRAGMA user_version`; tests open a database at an old version and migrate it. **Found by tests:** nested transactions (bulk move) failed, so inner transactions now join the outer one.

### 3.10 A release-only crash on Android
**Symptom (field report from a real phone).** Release APK showed the start-up error screen: `NoSuchMethodError ... SharedPreferencesApiRegistrar.getAll`.
**Cause.** R8 shrinking broke plugin Kotlin/Pigeon code.
**Fix.** Keep rules for plugin packages (`android_overlay/proguard-rules.pro`) and R8 full mode off, plus a start-up error screen that tells the user what happened instead of a blank window. Lesson: test release builds on a device, not just debug.

### 3.11 An updater that cannot be talked into installing junk
**Problem.** Auto-update is the most dangerous feature of a desktop app.
**Solution.** The check hits only this repository's GitHub releases API; assets must be https links into *this* repository (or GitHub's release-storage hosts); the installer's SHA-256 is verified against `SHA256SUMS.txt` and the update is **refused if the checksum is missing or wrong** (fail-closed). Pre-releases and drafts are never offered; the check can be turned off.
**Honest limit:** a checksum published next to the file protects against corruption, not against a compromised release. Code signing (Windows/macOS) and signed checksums are the next step.

---

## 4. Security model

| Area | Behaviour |
|---|---|
| Network | TLS validation on by default; redirect policy with credential stripping; no automatic retries; bounded request and response sizes |
| Secrets | OS keystore only; masked in UI, logs and previews; excluded from exports unless the user opts in |
| Untrusted input | Imports previewed, size-capped, never run scripts, never accept local file paths; server filenames are never used for saving |
| HTML responses | Rendered by a static renderer: no JavaScript, iframes or plugins; network images blocked until allowed; links open only after confirmation |
| Cookies | Per-host evaluation, `Secure` cookies not sent over http (except localhost), masked in the manager, never exported |
| Updater | Fail-closed checksum, pinned repository path, https only |
| Android | `allowBackup="false"`, so history and cookies are not copied into device backups |
| **Not done** | The SQLite file is **not** encrypted (use OS disk encryption; SQLCipher is a candidate); no public-suffix list for cookies; installers are unsigned |

Report vulnerabilities privately: [SECURITY.md](SECURITY.md).

---

## 5. Testing

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test --coverage
```

| Layer | What is tested | How |
|---|---|---|
| HTTP engine | redirects (same/cross origin, loops, never), truncation, timeouts, cancellation, mTLS, HTTP/2 | Real local HTTP/TLS servers |
| Persistence | migrations from older versions, transactions, collections, history | Real SQLite (in memory) |
| Domain | request builder, variables and inheritance, assertions, JSONPath, diff, scripting limits, cookie rules, importers/exporters | Plain Dart |
| OAuth | full PKCE flow, state mismatch, provider errors, timeout | Fake authorisation/token servers |
| Streaming | SSE parser, WebSocket echo | Local servers |
| UI | editor logic, theme contrast (WCAG ratios), EN/FA key parity, desktop/phone/RTL smoke tests | `flutter_test` |

**CI** (GitHub Actions): format check, analyze, tests with coverage, then release builds for Linux, Windows and macOS. **Release workflow:** a `v*` tag runs the checks, builds the installer (Inno Setup), `.dmg`, `.deb` and AppImage, writes `SHA256SUMS.txt` and publishes the release with notes taken from `CHANGELOG.md`. Details: [`docs/RELEASE.md`](docs/RELEASE.md).

**Known gaps:** typing/selection with real IMEs and mixed RTL text (the editor is only widget-tested), golden screenshots, real keystore behaviour, Android OAuth redirect on a device.

---

## 6. Run it

```bash
git clone https://github.com/ghaderi0x/PostBox.git && cd PostBox
flutter pub get
flutter run -d windows        # or: linux, macos, an Android device
```

Platform runner folders are committed. If you ever regenerate them, `./tool/setup_platforms.sh` re-applies the PostBox-specific changes (Android intent filters and compile SDK, macOS entitlements). Linux needs `clang cmake ninja-build pkg-config libgtk-3-dev libsecret-1-dev`; Windows needs Visual Studio 2022 with *Desktop development with C++*. Bundled fonts: Inter, JetBrains Mono, Vazirmatn (SIL OFL).

**Conventions.** New user-facing text goes into *both* language files; no setting without an effect and no dead button; no secret in logs or commits; behaviour changes update the docs and `CHANGELOG.md`. See [CONTRIBUTING.md](CONTRIBUTING.md).

---

## 7. Limitations and roadmap

- **Collections as files.** Git-friendly storage (like Bruno) is the biggest gap versus competitors; collections are SQLite plus export/import today.
- **Encryption at rest** (SQLCipher) and **code-signed installers**.
- **gRPC / MQTT**, HTTP/3, JSON-schema validation.
- Editor: no code folding or virtualised *editing*; very large bodies fall back to the read-only viewer.

## 8. Next improvements

- Golden-screenshot tests for the RTL and phone layouts, so visual regressions are caught in CI.
- Integration tests that drive a real desktop window (typing, drag-and-drop, tab reordering).
- Grow the scripting surface only from real use; keep the sandbox small enough to audit.

---

<p align="center">
  <sub>MIT © Uniqueone · by <a href="https://github.com/ghaderi0x">A.M Ghaderi</a></sub>
</p>
