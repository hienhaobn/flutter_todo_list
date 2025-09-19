import 'package:flutter/material.dart';
import 'package:flutter_provider/providers/navigation_provider.dart';
import 'package:flutter_provider/providers/task_provider.dart';
import 'package:flutter_provider/providers/theme_provider.dart';
import 'package:flutter_provider/screens/main/main_tab_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Flutter Provider App',
          theme: themeProvider.currentTheme,
          debugShowCheckedModeBanner: false,
          home: MainTabScreen(),
        );
      },
    );
  }
}
