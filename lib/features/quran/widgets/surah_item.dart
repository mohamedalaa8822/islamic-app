import 'package:flutter/material.dart';
import '../screens/surah_details_screen.dart'; 

class SurahItem extends StatelessWidget {
  final String surahName;
  final String versesCount;

  const SurahItem({
    Key? key,
    required this.surahName,
    required this.versesCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SurahDetailsScreen(surahName: surahName),
          ),
        );
      },
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    versesCount,
                    style: TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            VerticalDivider(
              color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F),
              thickness: 2.5, 
              width: 2.5
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    surahName,
                    style: TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}