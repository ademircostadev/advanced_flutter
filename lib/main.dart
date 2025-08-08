import 'package:advanced_flutter/presentation/controllers/theme_controller.dart';
import 'package:advanced_flutter/presentation/pages/my_home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

final themeController = ThemeController();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeController,
      builder: (context, value, child) {
        return MaterialApp(
          theme: value  ? ThemeData.dark() : ThemeData.light(),
          home: MyHomePage(),
        );
      }
    );
  }
}
