import 'package:flutter/material.dart';
import 'package:recipes_app/Auth/login.dart';
import 'package:recipes_app/Views/language.dart';
import 'package:recipes_app/Views/user_profile_tile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';


class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  bool isDarkMode = false;
  bool notificationsEnabled = true;
  String _language = 'English';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notificationsEnabled = prefs.getBool('notifications') ?? true;
      isDarkMode = prefs.getBool('darkMode') ?? false;
      _language = prefs.getString('language') == 'ar' ? 'Arabic' : 'English';
    });
  }

  Future<void> _saveNotificationSetting(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications', value);
  }

  Future<void> _saveDarkModeSetting(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(AppLocalizations.of(context)!.settingsTitle,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: Column(
            children: [
              UserProfileTile(),
              const Divider(),

              // Notifications
              SwitchListTile(
                title:  Text(AppLocalizations.of(context)!.notifications),
                subtitle:  Text(AppLocalizations.of(context)!.notificationsSubtitle),
                value: notificationsEnabled,
                onChanged: (val) {
                  setState(() => notificationsEnabled = val);
                  _saveNotificationSetting(val);
                },
                secondary: const Icon(Icons.notifications),
              ),
              const Divider(),

              // Dark Mode
              SwitchListTile(
                title:  Text(AppLocalizations.of(context)!.darkMode),
                subtitle:  Text(AppLocalizations.of(context)!.darkModeSubtitle),
                value: isDarkMode,
                onChanged: (val) {
                  setState(() => isDarkMode = val);
                  _saveDarkModeSetting(val);
                },
                secondary: const Icon(Icons.dark_mode),
              ),
              const Divider(),

              // Language
              ListTile(
                leading: const Icon(Icons.language),
                title:  Text(AppLocalizations.of(context)!.language),
                subtitle: Text(_language),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () async {
                  final selectedLanguage = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LanguageScreen()),
                  );

                  if (selectedLanguage != null) {
                    setState(() {
                      _language = selectedLanguage == 'ar' ? 'Arabic' : 'English';
                    });
                  }
                },

              ),
              const Divider(),

              // About
              ListTile(
                leading: const Icon(Icons.info_outline),
                title:  Text(AppLocalizations.of(context)!.aboutApp),
                subtitle:  Text(AppLocalizations.of(context)!.appVersion),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: "Recipes App",
                    applicationVersion: "1.0.0",
                    applicationLegalese: "© 2025 Recipes App",
                  );
                },
              ),
              const SizedBox(height: 100),

              // Logout
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  fixedSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title:  Text(AppLocalizations.of(context)!.confirmLogout),
                      content: Text(AppLocalizations.of(context)!.logoutMessage),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child:  Text(AppLocalizations.of(context)!.cancel, style: TextStyle(color: Colors.black)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                          onPressed: () async {
                            // Clear user data from SharedPreferences
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove('fullName');
                            await prefs.remove('email');
                            await prefs.remove('phone');

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => LoginScreen()),
                            );
                          },
                          child: Text(AppLocalizations.of(context)!.logout, style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:[
                    Icon(Icons.logout, color: Colors.white, size: 25),
                    SizedBox(width: 5),
                    Text(AppLocalizations.of(context)!.logout,
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}