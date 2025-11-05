import 'package:flutter/material.dart';
import 'package:liquid_settings/custom_container.dart';

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SettingsPage());
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  static bool isFutureMessagingEnabled = true;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isFutureMessaging = true;
  bool isPrivacyEnabled = false;
  bool isVanishEnabled = false;
  bool isTouchConnectEnabled = false;
  bool isWifiOnlyEnabled = false;
  bool isAutoVanishEnabled = false;
  bool isOfflineMessage = false;
  bool isTrackShare = false;
  bool isBluetooth = false;
  bool isNotification = false;

  void toggle(bool value, void Function(bool) setter) =>
      setState(() => setter(value));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 2, 20, 10),
            child: const Text(
              "Settings",
              style: TextStyle(
                color: Colors.cyan,
                // fontFamily: ,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: CustomGlassContainer(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              padding: const EdgeInsets.all(10),
              borderRadius: 0,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    buildSettingTile(
                      icon: Icons.wifi,
                      title: "Wi-Fi",
                      subtitle: "Wifi demo",
                      value: isFutureMessaging,
                      onChanged: (v) => setState(() => isFutureMessaging = v),
                    ),
                    buildSettingTile(
                      icon: Icons.bluetooth,
                      title: "Bluetooth",
                      subtitle: "bluetooth demo",
                      value: isPrivacyEnabled,
                      onChanged: (v) => setState(() => isPrivacyEnabled = v),
                    ),
                    buildSettingTile(
                      // svgAsset: 'assets/svg/Vector.svg',
                      icon: Icons.mobiledata_off_rounded,
                      title: "Mobile Data",
                      subtitle: "mobiledata demo",
                      value: isVanishEnabled,
                      onChanged: (v) => setState(() => isVanishEnabled = v),
                    ),
                    buildSettingTile(
                      // svgAsset: 'assets/svg/Vector(1).svg',
                      icon: Icons.nfc,
                      title: "Near By Connect",
                      subtitle: "near by demo",
                      value: isTouchConnectEnabled,
                      onChanged: (v) =>
                          setState(() => isTouchConnectEnabled = v),
                    ),
                    buildSettingTile(
                      icon: Icons.dark_mode,
                      title: "Dark Mode",
                      subtitle: "dark mode demo",
                      value: isWifiOnlyEnabled,
                      onChanged: (v) => setState(() => isWifiOnlyEnabled = v),
                    ),
                    buildSettingTile(
                      icon: Icons.timer_off,
                      title: "Vanish Mode",
                      subtitle: "vanish demo",
                      value: isAutoVanishEnabled,
                      onChanged: (v) => setState(() => isAutoVanishEnabled = v),
                    ),
                    buildSettingTile(
                      icon: Icons.offline_bolt,
                      title: "Offline",
                      subtitle: "offline demo",
                      value: isOfflineMessage,
                      onChanged: (v) => setState(() => isOfflineMessage = v),
                    ),
                    buildSettingTile(
                      icon: Icons.location_searching,
                      title: "Track Share",
                      subtitle: "Track-Map",
                      value: isTrackShare,
                      onChanged: (v) => setState(() => isTrackShare = v),
                    ),
                    buildSettingTile(
                      icon: Icons.light,
                      title: "LIght",
                      subtitle: "light demo",
                      value: isBluetooth,
                      onChanged: (v) => setState(() => isBluetooth = v),
                    ),
                    buildSettingTile(
                      icon: Icons.notifications_active_outlined,
                      title: "Notification",
                      subtitle: "Alert",
                      value: isNotification,
                      onChanged: (v) => setState(() => isNotification = v),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSettingTile({
    required IconData icon,

    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return CustomGlassContainer(
      // borderRadius: 20,
      // borderColor: Colors.red,
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(icon, color: Colors.cyan, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.cyan,
                          // fontFamily: AppFonts.appfonts,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.cyan,
                          // fontFamily: AppFonts.appfonts,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SquareSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class SquareSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const SquareSwitch({super.key, required this.value, required this.onChanged});

  @override
  State<SquareSwitch> createState() => _SquareSwitchState();
}

class _SquareSwitchState extends State<SquareSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _dropScale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _dropScale = Tween<double>(
      begin: 1.0,
      end: 1.15,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuad));
  }

  @override
  void didUpdateWidget(covariant SquareSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _controller.forward(from: 0); // Trigger water-drop scale animation
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool value = widget.value;

    return GestureDetector(
      onTap: () => widget.onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        width: 50,
        height: 24,
        decoration: BoxDecoration(
          color: value ? Colors.cyan : Colors.black,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.cyan, width: 2),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOutBack,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: ScaleTransition(
            scale: _dropScale,
            child: Container(
              width: 20,
              height: 15,
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: value ? Colors.black : Colors.cyan,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: value
                        ? Colors.black.withOpacity(0.5)
                        : Colors.cyan.withOpacity(0.5),
                    blurRadius: 6,
                    spreadRadius: 1,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
