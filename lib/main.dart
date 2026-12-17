import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_value_notifier/presentation/controllers/theme_controller.dart';
import 'package:gerenciamento_estado_value_notifier/presentation/pages/my_home_page.dart';

void main() {
  runApp(const MyApp());
}

final ThemeController themeController = ThemeController();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeController,
      builder: (context, value, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: value ? ThemeData.dark() : ThemeData.light(),
          home: const MyHomePage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
