import 'package:flutter/material.dart';

class SurahDetailsScreen extends StatelessWidget {
  final String surahName;

  const SurahDetailsScreen({Key? key, required this.surahName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    final List<String> verses = [
      "ذَلِكَ الْكِتَابُ لَا رَيْبَ فِيهِ هُدًى لِلْمُتَّقِينَ",
      "الَّذِينَ يُؤْمِنُونَ بِالْغَيْبِ وَيُقِيمُونَ الصَّلَاةَ وَمِمَّا رَزَقْنَاهُمْ يُنْفِقُونَ",
      "وَالَّذِينَ يُؤْمِنُونَ بِمَا أُنْزِلَ إِلَيْكَ وَمَا أُنْزِلَ مِنْ قَبْلِكَ وَبِالْآخِرَةِ هُمْ يُوقِنُونَ",
      "أُولَئِكَ عَلَى هُدًى مِنْ رَبِّهِمْ وَأُولَئِكَ هُمُ الْمُفْلِحُونَ",
    ];

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(isDark ? 'assets/images/bg.png' : 'assets/images/bg3-1.png'), 
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent, 
        
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: Text(
            "إسلامي",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black, 
            ),
          ),
          iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black), 
        ),
        
        body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141A2E).withOpacity(0.85) : const Color(0xFFF8F8F8).withOpacity(0.9),
            borderRadius: BorderRadius.circular(25),
            border: isDark ? Border.all(color: const Color(0xFFF8B825), width: 1) : null,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "سورة $surahName",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: isDark ? const Color(0xFFF8B825) : Colors.black, 
                    ),
                  ),
                  const SizedBox(width: 15),
                  Icon(
                    Icons.play_circle_fill,
                    color: isDark ? const Color(0xFFF8B825) : Colors.black87, 
                    size: 30,
                  ),
                ],
              ),
              Divider(
                color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F),
                thickness: 1.5,
                indent: 30, 
                endIndent: 30, 
              ),
              const SizedBox(height: 15),
              
              Expanded(
                child: ListView.builder(
                  itemCount: verses.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Text(
                        "${verses[index]} (${index + 1})", 
                        textAlign: TextAlign.center, 
                        textDirection: TextDirection.rtl, 
                        style: TextStyle(
                          fontSize: 22,
                          height: 1.8,
                          color: isDark ? const Color(0xFFF8B825) : Colors.black, 
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}