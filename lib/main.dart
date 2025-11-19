// This imports all the standard Material Design widgets
import 'package:flutter/material.dart';

// 1. Import the Firebase core package
import 'package:firebase_core/firebase_core.dart';
// 2. Import the auto-generated Firebase options file
import 'firebase_options.dart';

// 3. Import the native splash package
// NOTE: We intentionally avoid manually preserving/removing the native splash
// via flutter_native_splash. Let the plugin auto-hide the native splash on the
// first Flutter frame to prevent rare cases where the app stays stuck on the
// splash until the app is backgrounded/foregrounded.
// 1. Import the AuthWrapper
import 'package:ecommerce_app/screens/splash_screen.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart'; // 1. ADD THIS IMPORT

// --- PC STORE COLOR PALETTE ---
// Inspired by tech, gaming, and modern electronics.
const Color kDeepBlue = Color(0xFF0A192F); // Rich, dark blue for primary surfaces
const Color kCyberSilver = Color(0xFFBCC6D5); // Light gray for accents and text
const Color kNeonGreen = Color(0xFF64FFDA); // Bright green for highlights and CTAs
const Color kCharcoal = Color(0xFF8892B0); // Softer gray for body text
const Color kLightGray = Color(0xFF1E2A3A); // For card backgrounds and surfaces
const Color kErrorRed = Color(0xFFFF5252); // Standard error color
// --- END OF PALETTE ---


void main() async {
  // Ensure bindings are initialized before any async work
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 3. Run the app wrapped with our CartProvider
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. MaterialApp is the root of your app
    return MaterialApp(
      // 2. This removes the "Debug" banner
      debugShowCheckedModeBanner: false,
      title: 'PC Store App',
      // 1. --- THIS IS THE NEW, COMPLETE THEME ---

      theme: ThemeData(
        // 2. Set the main color scheme with PC store colors

        colorScheme: ColorScheme.fromSeed(
          seedColor: kDeepBlue,
          brightness: Brightness.dark,
          primary: kNeonGreen,
          onPrimary: kDeepBlue,
          secondary: kCyberSilver,
          onSecondary: kDeepBlue,
          error: kErrorRed,
          surface: kLightGray,
          background: kDeepBlue,
        ),
        useMaterial3: true,

        // 3. Set the background color for all screens

        scaffoldBackgroundColor: kDeepBlue,

        // 4. --- APPLY MODERN FONT: Poppins (clean & elegant) ---

        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).copyWith(
          headlineLarge: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: kCyberSilver,
            letterSpacing: -0.5,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          headlineMedium: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: kCyberSilver,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          titleLarge: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: kCyberSilver,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          titleMedium: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: kCyberSilver,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          bodyLarge: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: kCharcoal,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          bodyMedium: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: kCharcoal,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
        ),

        // 5. --- GLOBAL BUTTON STYLE ---

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kNeonGreen,
            foregroundColor: kDeepBlue,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 2,
            textStyle: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          ),
        ),

        // 6. --- GLOBAL TEXT BUTTON STYLE ---

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: kNeonGreen,
            textStyle: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          ),
        ),

        // 7. --- GLOBAL TEXT FIELD STYLE ---

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kLightGray,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: kCharcoal),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: kCharcoal),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: kNeonGreen, width: 2.0),
          ),
          labelStyle: GoogleFonts.poppins(
            color: kCharcoal,
            fontWeight: FontWeight.w500,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          hintStyle: GoogleFonts.poppins(
            color: kCharcoal.withOpacity(0.6),
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),

        // 8. --- GLOBAL CARD STYLE ---

        cardTheme: CardThemeData(
          elevation: 3,
          color: kLightGray,
          surfaceTintColor: kLightGray,
          shadowColor: Colors.black.withOpacity(0.08),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
        ),

        // 9. --- GLOBAL APPBAR STYLE ---

        appBarTheme: AppBarTheme(
          backgroundColor: kDeepBlue,
          foregroundColor: kCyberSilver,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: kCyberSilver,
            letterSpacing: 0.5,
          ).copyWith(fontFamilyFallback: ['Roboto', 'Noto Sans']),
          iconTheme: IconThemeData(color: kCyberSilver),
        ),

        // 10. --- FLOATING ACTION BUTTON STYLE ---

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: kNeonGreen,
          foregroundColor: kDeepBlue,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      // --- END OF NEW THEME ---

      home: const SplashScreen(),
    );
  }
}
