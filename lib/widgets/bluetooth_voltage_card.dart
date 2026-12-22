import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';

class BluetoothVoltageCard extends StatelessWidget {
  const BluetoothVoltageCard({
    super.key,
    required this.isConnected,
    required this.deviceName,
    required this.voltage,
    this.onBluetoothTap,
  });

  final bool isConnected;
  final String deviceName;
  final double? voltage;
  final VoidCallback? onBluetoothTap;

  static const Color _white = Color(0xFFFFFFFF);
  static const Color _blue = Color(0xFF378FFF);
  static const Color _textDark = Color(0xFF26374A);
  static const Color _textSecondary = Color(0xFF8290A0);
  static const Color _transparent = Color(0x00000000);

  @override
  Widget build(BuildContext context) {
    final voltageText = voltage == null || voltage! <= 0
        ? '--'
        : voltage!.toStringAsFixed(1);

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          height: 116,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _white.withValues(alpha: 0.76),
                const Color(0xFFEAF4FF).withValues(alpha: 0.52),
                _white.withValues(alpha: 0.36),
              ],
            ),
            border: Border.all(
              color: _white.withValues(alpha: 0.85),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6AAEFF).withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
              BoxShadow(
                color: _white.withValues(alpha: 0.7),
                blurRadius: 8,
                offset: const Offset(-2, -2),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Glass highlight
              Positioned(
                top: 0,
                left: 24,
                right: 24,
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _transparent,
                        _white.withValues(alpha: 0.95),
                        _transparent,
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    // Bluetooth section
                    Expanded(
                      child: GestureDetector(
                        onTap: onBluetoothTap,
                        behavior: HitTestBehavior.opaque,
                        child: Row(
                          children: [
                            _GlassIcon(
                              icon: CupertinoIcons.bluetooth,
                              color: isConnected
                                  ? _blue
                                  : const Color(0xFF929BA8),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    isConnected ? '蓝牙已连接' : '蓝牙未连接',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: _textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    isConnected ? deviceName : '点击连接车辆',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: _textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              CupertinoIcons.chevron_right,
                              size: 13,
                              color: Color(0xFF9AA8B8),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Glass divider
                    Container(
                      width: 1,
                      height: 54,
                      margin: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            _transparent,
                            const Color(0xFF9DB8D5).withValues(alpha: 0.35),
                            _transparent,
                          ],
                        ),
                      ),
                    ),

                    // Voltage section
                    Expanded(
                      child: Row(
                        children: [
                          const _GlassIcon(
                            icon: CupertinoIcons.bolt_fill,
                            color: _blue,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  '车辆电压',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF718196),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: voltageText,
                                          style: const TextStyle(
                                            fontSize: 25,
                                            fontWeight: FontWeight.w700,
                                            color: _blue,
                                            letterSpacing: -0.8,
                                          ),
                                        ),
                                        const TextSpan(
                                          text: ' V',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF719CCF),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassIcon extends StatelessWidget {
  const _GlassIcon({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFFFFFF).withValues(alpha: 0.95),
            color.withValues(alpha: 0.10),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFFFFFFF).withValues(alpha: 0.9),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: 21),
    );
  }
}
