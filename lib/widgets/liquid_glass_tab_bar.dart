import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';

class LiquidGlassTabBar extends StatelessWidget {
  const LiquidGlassTabBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            color: CupertinoColors.white.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: CupertinoColors.white.withValues(alpha: 0.75),
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              _buildTabItem(
                index: 0,
                icon: CupertinoIcons.house,
                activeIcon: CupertinoIcons.house_fill,
                label: '首页',
              ),
              _buildTabItem(
                index: 1,
                icon: CupertinoIcons.person,
                activeIcon: CupertinoIcons.person_fill,
                label: '我的',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final selected = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: selected
                ? CupertinoColors.white.withValues(alpha: 0.75)
                : CupertinoColors.transparent,
            borderRadius: BorderRadius.circular(26),
            border: selected
                ? Border.all(
                    color: CupertinoColors.white.withValues(alpha: 0.9),
                  )
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                selected ? activeIcon : icon,
                size: 23,
                color: selected
                    ? CupertinoColors.black
                    : CupertinoColors.systemGrey,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  color: selected
                      ? CupertinoColors.black
                      : CupertinoColors.systemGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
