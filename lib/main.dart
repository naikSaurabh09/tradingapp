import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tradingapp/app/routes/routes.dart';

void main() {
  runApp(
      const ProviderScope(
          child: TradingApp(),
      ),
  );
}

class TradingApp extends ConsumerWidget{

  const TradingApp({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Saurabh Naik\'s Trading App',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
