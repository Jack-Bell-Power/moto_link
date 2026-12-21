import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:native_liquid_glass/native_liquid_glass.dart';

import '../widgets/liquid_glass_tab_bar.dart';
import 'home_page.dart';
import 'me_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [HomePage(), MePage()];

  Future<void> _onTabChanged(int index) async {
    if (index == _currentIndex) return;

    await NativeLiquidGlassLifecycle.suppressGlassEffects();

    if (!mounted) {
      await NativeLiquidGlassLifecycle.unsuppressGlassEffects();
      return;
    }

    setState(() {
      _currentIndex = index;
    });

    await Future<void>.delayed(const Duration(milliseconds: 200));

    await NativeLiquidGlassLifecycle.unsuppressGlassEffects();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      child: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(index: _currentIndex, children: _pages),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: AppLiquidGlassTabBar(
                currentIndex: _currentIndex,
                onTap: _onTabChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
