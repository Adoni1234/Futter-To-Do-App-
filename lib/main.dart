import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/settings_controller.dart';
import 'controllers/task_controller.dart';
import 'views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TaskController _taskController = TaskController();
  final SettingsController _settingsController = SettingsController();

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  /// Carga las preferencias guardadas y las tareas al iniciar la app,
  /// de modo que el tema y el idioma correctos se apliquen desde el arranque.
  Future<void> _loadInitialData() async {
    await _settingsController.loadPreferences();
    await _taskController.loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _taskController),
        ChangeNotifierProvider.value(value: _settingsController),
      ],
      child: Consumer<SettingsController>(
        builder: (context, settings, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'To-Do App',
            themeMode: settings.themeMode,
            theme: ThemeData(
              brightness: Brightness.light,
              colorSchemeSeed: Colors.teal,
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorSchemeSeed: Colors.teal,
              useMaterial3: true,
            ),
            home: const HomeView(),
          );
        },
      ),
    );
  }
}
