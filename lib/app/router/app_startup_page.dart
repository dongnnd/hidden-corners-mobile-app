import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../shared/ui/app_loading_view.dart';
import '../../shared/ui/app_page_shell.dart';

class AppStartupPage extends StatelessWidget {
  const AppStartupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AppPageShell(
      child: AppLoadingView(
        title: l10n.startupTitle,
        subtitle: l10n.startupSubtitle,
      ),
    );
  }
}
