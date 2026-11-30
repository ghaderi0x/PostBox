# Contributing

Thanks for helping. Please keep changes small and tested. The architecture and
design decisions are explained in [DEVELOPERS.md](DEVELOPERS.md).

1. `flutter pub get`
2. Before a pull request, all of these must pass:
   ```
   dart format .
   flutter analyze
   flutter test
   ```
3. Do not add a setting that has no effect, a placeholder screen or a dead button.
4. Never log or commit secrets, tokens or personal data. Use the helpers in `lib/core/util/redact.dart`.
5. New user-facing text goes into both `lib/l10n/strings_en.dart` and `strings_fa.dart` with identical keys and placeholders (a test checks it).
6. Behaviour changes update `CHANGELOG.md` and, where relevant, `README.md`, `DEVELOPERS.md` or `docs/SCRIPTING.md`.
7. New dependencies need a reason, a licence check and a platform check.

By contributing you agree your work is released under the MIT licence.
