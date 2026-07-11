import 'package:flutter/material.dart';
import '../../quran/screens/quran_screen.dart';
import '../../hadith/screens/hadith_screen.dart';
import '../../sebha/screens/sebha_screen.dart';
import '../../radio/screens/radio_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 3; 

  final List<Widget> _pages = [
    const RadioScreen(),  
    const SebhaScreen(),  
    const HadithScreen(), 
    const QuranScreen(),  
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF141A2E) : const Color(0xFFE2E2E2), 
      body: _pages[_currentIndex], 
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: theme.bottomNavigationBarTheme.backgroundColor, 
        selectedItemColor: theme.bottomNavigationBarTheme.selectedItemColor, 
        unselectedItemColor: theme.bottomNavigationBarTheme.unselectedItemColor, 
        showUnselectedLabels: true, 
        type: BottomNavigationBarType.fixed, 
        items: const [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/images/radio.png')),
            label: "راديو",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/images/sebha.png')),
            label: "سبحة",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/images/quran-quran-svgrepo-com.png')),
            label: "الأحاديث",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/images/quran (1).png')),
            label: "القرآن",
          ),
        ],
      ),
    );
  }
}