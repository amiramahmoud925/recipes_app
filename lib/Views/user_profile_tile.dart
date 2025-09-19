import 'package:flutter/material.dart';
import 'package:recipes_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'edit_profile.dart';

class UserProfileTile extends StatefulWidget {
  const UserProfileTile({super.key});

  @override
  State<UserProfileTile> createState() => _UserProfileTileState();
}

class _UserProfileTileState extends State<UserProfileTile> {
  String _userName = '';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('fullName') ?? 'User';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(_userName),
      subtitle:  Text(AppLocalizations.of(context)!.editprofile),
      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const EditProfileScreen()),
        ).then((_) => _loadUserName());
      },
    );
  }
}