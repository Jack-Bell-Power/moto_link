import 'package:cupertino_ui/cupertino_ui.dart';

import '../widgets/bluetooth_voltage_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page title.
              const Text(
                '我的车辆',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF202B3A),
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                '欢迎使用 Moto Link',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF8995A5),
                ),
              ),

              const SizedBox(height: 26),

              // Bluetooth and Voltage Liquid Glass Card
              BluetoothVoltageCard(
                isConnected: true,
                deviceName: 'DX-123456',
                voltage: 72.8,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
