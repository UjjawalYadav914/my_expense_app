import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_expense_app/widgets/expenses.dart';

var KcolorScheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 165, 36, 156),
);

var kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 165, 36, 156),
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    // fn,
  // ) {
    runApp(
      MaterialApp(
        darkTheme: ThemeData.dark().copyWith(
          useMaterial3: true,
          colorScheme: kDarkColorScheme,
          cardTheme: const CardThemeData().copyWith(
            color: kDarkColorScheme.secondaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kDarkColorScheme.primaryContainer,
              foregroundColor: kDarkColorScheme.onPrimaryContainer,
            ),
          ),
        ),
        theme: ThemeData().copyWith(
          useMaterial3: true,
          colorScheme: KcolorScheme,
          appBarTheme: const AppBarTheme().copyWith(
            backgroundColor: KcolorScheme.onPrimaryContainer,
            foregroundColor: KcolorScheme.primaryContainer,
          ),
          cardTheme: CardThemeData(
            color: KcolorScheme.secondaryContainer,
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: KcolorScheme.primaryContainer,
            ),
          ),
          textTheme: ThemeData().textTheme.copyWith(
            titleLarge: TextStyle(
              fontWeight: FontWeight.bold,
              color: KcolorScheme.onSecondaryContainer,
              fontSize: 14,
            ),
          ),
        ),

        debugShowCheckedModeBanner: false,
        home: Expenses(),
      ),
    );
  }
