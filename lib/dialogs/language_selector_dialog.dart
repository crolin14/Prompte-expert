import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/locale_provider.dart';

class LanguageSelectorDialog extends StatelessWidget {
  const LanguageSelectorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocaleProvider>();

    return AlertDialog(
      title: const Text('Select Language / Choisir la langue'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: LocaleProvider.supportedLocales.length,
          itemBuilder: (context, index) {
            final locale = LocaleProvider.supportedLocales[index];
            final name = provider.getLanguageName(locale.languageCode);
            final isSelected = provider.currentLocale.languageCode == locale.languageCode;

            return ListTile(
              title: Text(name, style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Theme.of(context).primaryColor : null,
              )),
              trailing: isSelected ? const Icon(Icons.check, color: Colors.green) : null,
              onTap: () {
                provider.setLocale(locale);
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
    );
  }
}