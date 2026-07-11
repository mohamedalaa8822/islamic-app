import 'package:flutter/material.dart';

class RadioScreen extends StatelessWidget {
  const RadioScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(isDark ? 'assets/images/bg.png' : 'assets/images/bg3-1.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 50),
          Text(
            "إسلامي",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const Spacer(flex: 1),
          Image.asset(
            'assets/images/radio_image.png',
            width: 350,
          ),
          const SizedBox(height: 40),
          Text(
            "إذاعة القرآن الكريم",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 40),
          Image.asset(
            'assets/images/audio_controls.png',
            width: 250,
            fit: BoxFit.contain,
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}