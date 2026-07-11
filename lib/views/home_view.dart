import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/settings_controller.dart';
import '../controllers/task_controller.dart';
import '../utils/app_strings.dart';
import 'widgets/task_tile.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _addTask(TaskController controller) {
    controller.addTask(_titleController.text);
    _titleController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final taskController = context.watch<TaskController>();
    final settingsController = context.watch<SettingsController>();
    final lang = settingsController.languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.of(lang, 'title'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      hintText: AppStrings.of(lang, 'newTaskHint'),
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(taskController),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _addTask(taskController),
                  child: Text(AppStrings.of(lang, 'add')),
                ),
              ],
            ),
          ),
          Expanded(
            child: taskController.tasks.isEmpty
                ? Center(child: Text(AppStrings.of(lang, 'noTasks')))
                : ListView.builder(
                    itemCount: taskController.tasks.length,
                    itemBuilder: (context, index) {
                      final task = taskController.tasks[index];
                      return TaskTile(
                        task: task,
                        onToggle: () => taskController.toggleCompleted(task),
                        onDelete: () => taskController.deleteTask(task.id!),
                        deleteLabel: AppStrings.of(lang, 'delete'),
                      );
                    },
                  ),
          ),
          const Divider(height: 1),
          _buildSettingsPanel(context, settingsController, lang),
        ],
      ),
    );
  }

  /// Panel inferior con el Switch de tema y el selector de idioma.
  Widget _buildSettingsPanel(
    BuildContext context,
    SettingsController settings,
    String lang,
  ) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.of(lang, 'settings'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(AppStrings.of(lang, 'darkTheme')),
            value: settings.isDarkTheme,
            onChanged: settings.setDarkTheme,
          ),
          Row(
            children: [
              Text('${AppStrings.of(lang, 'language')}: '),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: settings.languageCode,
                items: const [
                  DropdownMenuItem(value: 'es', child: Text('Español')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'fr', child: Text('Français')),
                ],
                onChanged: (value) {
                  if (value != null) settings.setLanguage(value);
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                await settings.savePreferences();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppStrings.of(lang, 'preferencesSaved')),
                    ),
                  );
                }
              },
              child: Text(AppStrings.of(lang, 'savePreferences')),
            ),
          ),
        ],
      ),
    );
  }
}
