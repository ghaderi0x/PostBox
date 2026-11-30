# Third-party notices

PostBox's own code is MIT licensed (see `LICENSE`).

**The authoritative list is generated from the dependencies themselves:** the in-app licence page (*Settings → About → Third-party notices*) shows the full licence text of every package and font that is actually bundled, taken from the packages' own `LICENSE` files through Flutter's `LicenseRegistry`. To audit from the command line: `flutter pub deps --style=compact`.

## Runtime packages

`flutter`, `flutter_localizations`, `flutter_bloc`, `shared_preferences`, `sqlite3` (bundles SQLite, public domain), `path_provider`, `path`, `flutter_secure_storage`, `url_launcher`, `crypto`, `app_links`, `file_picker`, `desktop_drop`, `http2`, `flutter_widget_from_html_core`.

Development only: `flutter_launcher_icons`, `flutter_native_splash`, `flutter_lints`.

## Fonts (bundled in `assets/fonts`)

All under the SIL Open Font License 1.1; the licence texts sit next to the files.

| Font | Licence file |
|---|---|
| Inter 4.1 | `OFL-Inter.txt` |
| Vazirmatn (and the derived `PostBoxDigits`) | `OFL-Vazirmatn.txt` |
| JetBrains Mono 2.304 | `OFL-JetBrainsMono.txt` |
