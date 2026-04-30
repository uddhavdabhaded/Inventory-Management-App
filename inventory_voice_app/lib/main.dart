import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'bloc/inventory/inventory_bloc.dart';
import 'bloc/inventory/inventory_event.dart';
import 'bloc/voice_search/voice_search_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/models/item_model.dart';
import 'data/repositories/inventory_repository.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Initialize Hive
  await Hive.initFlutter();

  // Register Hive Adapters
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(ItemModelAdapter());
  }

  // Open Hive Box
  await Hive.openBox<ItemModel>('inventory');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = InventoryRepository();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<InventoryRepository>(
          create: (_) => repository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<InventoryBloc>(
            create: (context) => InventoryBloc(repository: repository)
              ..add(const LoadItems()),
          ),
          BlocProvider<VoiceSearchBloc>(
            create: (context) =>
                VoiceSearchBloc(repository: repository),
          ),
        ],
        child: MaterialApp(
          title: 'InvenVoice',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
