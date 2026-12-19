import 'package:flutter/material.dart';

const Color kPrimary = Color(0xFF1456F0);
const Color kPrimaryDark = Color(0xFF0B3FC4);

const LinearGradient kHeaderGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [kPrimaryDark, kPrimary],
);

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

ThemeData buildTheme(Brightness brightness) {
  final isLight = brightness == Brightness.light;
  return ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(seedColor: kPrimary, brightness: brightness),
    scaffoldBackgroundColor:
        isLight ? const Color(0xFFF1F5FF) : const Color(0xFF0F1420),
  );
}


class CurvedPage extends StatelessWidget {
  final String title;
  final Widget body;
  const CurvedPage({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 200,
          child: Container(
            decoration: const BoxDecoration(gradient: kHeaderGradient),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: SizedBox(
              height: 80,
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          top: 130,
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: body,
          ),
        ),
      ],
    );
  }
}