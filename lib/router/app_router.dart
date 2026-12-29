import 'package:auto_route/auto_route.dart';
import '../pages/main_page.dart';
import '../pages/on_board_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({required this.showOnBoard});

  final bool showOnBoard;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnBoardRoute.page, initial: showOnBoard),
    AutoRoute(page: MainRoute.page, initial: !showOnBoard),
  ];
}
