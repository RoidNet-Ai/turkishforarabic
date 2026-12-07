import 'package:material_ui/material_ui.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'core/config.dart';
import 'core/money.dart';
import 'core/store.dart';
import 'features/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await Store.open();
  await Money.init(store);
  if (Money.available) await MobileAds.instance.initialize();
  runApp(TurkishForArabic(store: store));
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
      fontFamily: 'Oxygen',
      fontFamilyFallback: const ['Almarai'],
    ),
    darkTheme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppConfig.seed,
        brightness: Brightness.dark,
      ),
      fontFamily: 'Oxygen',
      fontFamilyFallback: const ['Almarai'],
    ),
    home: HomePage(store: store),
  );
}
