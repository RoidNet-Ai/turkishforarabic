import 'package:material_ui/material_ui.dart';

import 'core/config.dart';
import 'core/store.dart';
import 'features/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(TurkishForArabic(store: await Store.open()));
}

class TurkishForArabic extends StatelessWidget {
  const TurkishForArabic({super.key, required this.store});
  final Store store;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: AppConfig.seed),
      fontFamilyFallback: const ['NotoNaskhArabic'],
    ),
    darkTheme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppConfig.seed,
        brightness: Brightness.dark,
      ),
      fontFamilyFallback: const ['NotoNaskhArabic'],
    ),
    home: HomePage(store: store),
  );
}
