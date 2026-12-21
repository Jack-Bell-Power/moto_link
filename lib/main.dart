import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:native_liquid_glass/native_liquid_glass.dart';

import 'pages/main_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      navigatorObservers: [
        LiquidGlassNavigatorObserver(),
      ],
      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.black,
      ),
      home: const MainPage(),
    );
  }
}
