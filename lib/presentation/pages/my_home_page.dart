
import 'package:advanced_flutter/main.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ChangeNotifier')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Trocar tema do App', style: Theme.of(context).textTheme.headlineLarge),
            ValueListenableBuilder(
                valueListenable: themeController,
                builder: (context, value, child) {
                  return Switch(
                    value: value,
                    onChanged: (value) {
                      themeController.toggleTheme();
                    },
                  );
                }
            ),
          ],
        ),
      ),
    );
  }
//
// @override
// void dispose() {
// themeController.removeListener(callback);
//   super.dispose();
// }
}
