import 'package:flutter/widgets.dart';
import 'package:native_liquid_glass/native_liquid_glass.dart' as native_glass;

class AppLiquidGlassTabBar extends StatelessWidget {
  const AppLiquidGlassTabBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return native_glass.LiquidGlassTabBar(
      items: const [
        native_glass.LiquidGlassTabItem(
          label: '首页',
          icon: native_glass.NativeLiquidGlassIcon.sfSymbol('house'),
          selectedIcon: native_glass.NativeLiquidGlassIcon.sfSymbol(
            'house.fill',
          ),
        ),
        native_glass.LiquidGlassTabItem(
          label: '我的',
          icon: native_glass.NativeLiquidGlassIcon.sfSymbol('person'),
          selectedIcon: native_glass.NativeLiquidGlassIcon.sfSymbol(
            'person.fill',
          ),
        ),
      ],
      currentIndex: currentIndex,
      onTabSelected: onTap,
      height: 72,
      showLabels: true,
    );
  }
}
