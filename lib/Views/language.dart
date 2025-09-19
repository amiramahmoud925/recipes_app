import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Provider/local_provider.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Choose Language")),
      body: Column(
        children: [
          ListTile(
            title: const Text("English"),
            onTap: () {
              localeProvider.setLocale(const Locale('en'));
              Navigator.pop(context, 'en');
            },
          ),
          ListTile(
            title: const Text("Arabic"),
            onTap: () {
              localeProvider.setLocale(const Locale('ar'));
              Navigator.pop(context, 'ar');
            },
          ),
        ],
      ),
    );
  }
}
