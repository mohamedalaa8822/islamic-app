import 'package:flutter/material.dart';
import '../widgets/surah_item.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    final List<String> surahNames = List.generate(15, (index) => "البقرة");
    final List<String> versesCounts = List.generate(15, (index) => "286");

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
          Image.asset('assets/images/quran_header_icn.png', height: 210),
          const SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F), width: 2.5),
                bottom: BorderSide(color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F), width: 2.5),
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          "عدد الآيات",
                          style: TextStyle(
                            fontSize: 22, 
                            fontWeight: FontWeight.bold,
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
                          "إسم السورة",
                          style: TextStyle(
                            fontSize: 22, 
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: surahNames.length,
              padding: EdgeInsets.zero, 
              itemBuilder: (context, index) {
                return SurahItem(
                  surahName: surahNames[index],
                  versesCount: versesCounts[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}