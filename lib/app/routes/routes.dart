
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tradingapp/app/dashboard/views/dashboard_screen.dart';
import 'package:tradingapp/app/login/views/splash_screen.dart';
import 'package:tradingapp/app/main_navigation/main_navigation_screen.dart';
import 'package:tradingapp/app/orders/views/orders_screen.dart';
import 'package:tradingapp/app/portfolio/views/portfolio_screen.dart';
import 'package:tradingapp/app/profile/views/profile_screen.dart';
import 'package:tradingapp/app/routes/app_routes.dart';
import 'package:tradingapp/app/watchlist/views/watchlist_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.initialRoute,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainNavigationScreen(
            navigationShell: navigationShell,
          );
        },
        branches: [
          // Dashboard
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) =>
                const DashboardScreen(),
              ),
            ],
          ),

          // Watchlist
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.watchlist,
                builder: (context, state) =>
                const WatchlistScreen(),
              ),
            ],
          ),

          // Portfolio
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.portfolio,
                builder: (context, state) =>
                const PortfolioScreen(),
              ),
            ],
          ),

          // Orders
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.orders,
                builder: (context, state) =>
                const OrdersScreen(),
              ),
            ],
          ),

          // Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) =>
                const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

  GoRoute(
    parentNavigatorKey: rootNavigatorKey,
    path: AppRoutes.initialRoute,
    builder: (context, state) {

      return const SplashScreen();
    },
  ),

      // Stock details
      // GoRoute(
      //   parentNavigatorKey: rootNavigatorKey,
      //   path: AppRoutes.stockDetails,
      //   builder: (context, state) {
      //     final symbol = state.pathParameters['symbol']!;
      //
      //     return StockDetailsScreen(
      //       symbol: symbol,
      //     );
      //   },
      // ),

      // Buy / Sell
      // GoRoute(
      //   parentNavigatorKey: rootNavigatorKey,
      //   path: AppRoutes.placeOrder,
      //   builder: (context, state) {
      //     final symbol = state.pathParameters['symbol']!;
      //
      //     return OrderPlacementScreen(
      //       symbol: symbol,
      //     );
      //   },
      // ),

      // Order details
      // GoRoute(
      //   parentNavigatorKey: rootNavigatorKey,
      //   path: AppRoutes.orders,
      //   builder: (context, state) {
      //     final orderId = state.pathParameters['orderId']!;
      //
      //     return OrderDetailsScreen(
      //       orderId: orderId,
      //     );
      //   },
      // ),

      // Settings
      // GoRoute(
      //   path: AppRoutes.settings,
      //   builder: (context, state) =>
      //   const SettingsScreen(),
      // ),
    ],
  );

  ref.onDispose(router.dispose);

  return router;
});