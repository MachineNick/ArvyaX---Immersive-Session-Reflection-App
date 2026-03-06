import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'data/models/ambience.dart';
import 'data/models/reflection.dart';
import 'features/ambience/ambience_list_screen.dart';
import 'features/journal/journal_history_screen.dart';
import 'shared/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  Hive.registerAdapter(AmbienceAdapter());
  Hive.registerAdapter(ReflectionAdapter());
  
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ArvyaX',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const AmbienceListScreen(),
      routes: {
        '/journal': (context) => const JournalHistoryScreen(),
      },
    );
  }
}
