import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_value_notifier/presentation/controllers/theme_controller.dart';

void main() {
  runApp(const MyApp());
}

final ThemeController themeController = ThemeController();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: themeController.isDarkTheme ? ThemeData.dark() : ThemeData.light(),
          home: const MyHomePage(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  initState() {
    super.initState();
    themeController.addListener(callback);
  }

  void callback() {
    setState(() {});
  }

  @override
  dispose() {
    themeController.removeListener(callback);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Notifier')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Trocar tema do aplicativo'),
            ListenableBuilder(
              listenable: themeController,
              builder: (context, child) {
                return Switch(
                  value: themeController.isDarkTheme,
                  onChanged: (value) {
                    themeController.toggleTheme();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
