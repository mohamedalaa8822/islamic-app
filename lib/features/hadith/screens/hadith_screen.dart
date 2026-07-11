import 'package:flutter/material.dart';
import '../widgets/hadith_item.dart';

class HadithScreen extends StatelessWidget {
  const HadithScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    final List<String> ahadithList = List.generate(20, (index) => "الحديث رقم ${index + 1}");

    return Container(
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
          const SizedBox(height: 10),
          Image.asset('assets/images/hadith_header.png', height: 210),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F), width: 2.5),
                bottom: BorderSide(color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F), width: 2.5),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                "الأحاديث",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26, 
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: ahadithList.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return HadithItem(
                  title: ahadithList[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}