import 'package:flutter/material.dart';
import 'package:primallift/core/widgets/placeholder_screen.dart';
import 'package:primallift/l10n/app_localizations.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: AppLocalizations.of(context).navLibrary,
      icon: Icons.menu_book_rounded,
    );
  }
}
