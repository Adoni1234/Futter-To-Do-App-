
class AppStrings {
  static const Map<String, Map<String, String>> _strings = {
    'es': {
      'title': 'Lista de Tareas',
      'newTaskHint': 'Nueva tarea...',
      'add': 'Añadir',
      'noTasks': 'No hay tareas todavía',
      'settings': 'Preferencias',
      'darkTheme': 'Tema oscuro',
      'language': 'Idioma',
      'savePreferences': 'Guardar preferencias',
      'preferencesSaved': 'Preferencias guardadas',
      'delete': 'Eliminar',
    },
    'en': {
      'title': 'To-Do List',
      'newTaskHint': 'New task...',
      'add': 'Add',
      'noTasks': 'No tasks yet',
      'settings': 'Settings',
      'darkTheme': 'Dark theme',
      'language': 'Language',
      'savePreferences': 'Save preferences',
      'preferencesSaved': 'Preferences saved',
      'delete': 'Delete',
    },
    'fr': {
      'title': 'Liste de Tâches',
      'newTaskHint': 'Nouvelle tâche...',
      'add': 'Ajouter',
      'noTasks': 'Aucune tâche pour le moment',
      'settings': 'Préférences',
      'darkTheme': 'Thème sombre',
      'language': 'Langue',
      'savePreferences': 'Enregistrer les préférences',
      'preferencesSaved': 'Préférences enregistrées',
      'delete': 'Supprimer',
    },
  };


  static String of(String code, String key) {
    return _strings[code]?[key] ?? _strings['es']![key] ?? key;
  }
}
