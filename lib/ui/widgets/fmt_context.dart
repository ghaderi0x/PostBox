import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/util/format.dart';
import '../../features/settings/application/settings_cubit.dart';
import '../../l10n/strings.dart';

/// The number/date formatter for what is on screen right now.
///
/// Persian digits are a Persian-interface feature: the setting only has an
/// effect while the interface language is Persian, so an English interface
/// always shows Latin digits.
Fmt fmtFor(BuildContext context, {bool listen = true}) {
  final s = listen
      ? context.watch<SettingsCubit>().state
      : context.read<SettingsCubit>().state;
  final persianUi = AppStrings.of(context).locale.languageCode == 'fa';
  return Fmt(
    persianDigits: s.persianDigits && persianUi,
    jalali: s.jalaliDates,
  );
}
