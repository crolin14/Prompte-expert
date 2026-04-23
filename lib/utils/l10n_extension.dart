import 'package:flutter/material.dart';
import '../l10n/generated/app_localizations.dart';

/// Extension pour accéder facilement aux traductions depuis n'importe quel BuildContext.
/// Usage : context.l10n.nav_home (au lieu de AppLocalizations.of(context)!.nav_home)
extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
