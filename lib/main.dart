import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_converter/core/constants/theme/app_theme.dart';
import 'package:unit_converter/provider/theme_provider.dart';
import 'package:unit_converter/provider/converter_provider.dart';


import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConverterProvider()),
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
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Unit Converter",

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      home: const HomeScreen(),
    );
  }
}