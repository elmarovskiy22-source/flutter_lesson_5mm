import 'package:flutter/material.dart';
import 'router/app_router.dart';
import 'utils/on_board_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final hasSeenOnBoard = await OnBoardStorage.hasSeen();
  runApp(MyApp(showOnBoard: !hasSeenOnBoard));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.showOnBoard});

  final bool showOnBoard;

  late final _router = AppRouter(showOnBoard: showOnBoard);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Задачи',
      debugShowCheckedModeBanner: false,
      routerConfig: _router.config(),
    );
  }
}
