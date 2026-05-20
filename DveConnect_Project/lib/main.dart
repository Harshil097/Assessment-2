import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mini_project/Screens/SignUp_Screen.dart';
import 'package:provider/provider.dart';
import 'Core/theme/app_theme.dart';
import 'Providers/gig_provider.dart';
import 'Providers/theme_provider.dart';
import 'Repositories/gig_repositories.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart'; // tera existing login screen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Dummy data sirf ek baar add karo, phir comment karo
  await GigRepository().addDummyGigs();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GigProvider()),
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
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Gig-Go',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode, // ThemeProvider se control hoga
      home: const AuthWrapper(),
      routes: {
        'HomePage' : (context) => HomeScreen(),
        'LoginPage' : (context) => LoginScreen(),
        'SignupPage' : (context) => SignupScreen(),
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        // Firebase check kar raha hai
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Colors.deepPurple),
            ),
          );
        }

        // User logged in — HomeScreen
        if (snapshot.hasData && snapshot.data != null) {
          return const HomeScreen();
        }

        // User logged out — LoginScreen
        return const LoginScreen();
      },
    );
  }
}