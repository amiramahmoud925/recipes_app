import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipes_app/Auth/forget_password.dart';
import 'package:recipes_app/Auth/login.dart';
import 'package:recipes_app/Provider/favorite_provider.dart';
import 'package:recipes_app/Provider/quantity.dart';
import 'package:recipes_app/Views/home-screen.dart';
import 'package:recipes_app/Views/recipe_details_screen.dart';
import 'package:recipes_app/Views/setting-screen.dart';
import 'package:recipes_app/onboardingscreens.dart';
import 'package:recipes_app/Views/main-screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:recipes_app/l10n/app_localizations.dart';
import 'package:recipes_app/Views/view_all_items.dart';

import 'Provider/local_provider.dart';
import 'Provider/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => QuantityProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      locale: localeProvider.locale,
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {

    Future.delayed(Duration(seconds: 5)).then((value) =>
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => OnBoardingScreens(),
          ),
        ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(child: Image.asset("images/splash.jpg" , fit: BoxFit.cover,)),
          ],
        )
    );
  }
}

