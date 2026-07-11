import 'package:flutter/material.dart';

class HadithDetailsScreen extends StatelessWidget {
  final String hadithTitle;

  const HadithDetailsScreen({Key? key, required this.hadithTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    const String hadithContent = 
        "عن أمير المؤمنين أبي حفص عمر بن الخطاب رضي الله عنه ، قال : سمعت رسول الله صلى الله عليه وسلم يقول : ( إنما الأعمال بالنيات وإنما لكل امرئ ما نوى . فمن كانت هجرته إلى الله ورسوله فهجرته إلى الله ورسوله ومن كانت هجرته لدنيا يصيبها أو امرأة ينكحها فهجرته إلى ما هاجر إليه ) .\n\nرواه إمام المحدثين أبو عبد الله محمد بن إسماعيل بن ابراهيم بن المغيره بن برد زبه البخاري";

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
              Text(
                hadithTitle, 
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: isDark ? const Color(0xFFF8B825) : Colors.black, 
                ),
              ),
              const SizedBox(height: 10),
              
              Divider(
                color: isDark ? const Color(0xFFF8B825) : const Color(0xFFB7935F),
                thickness: 1.5,
                indent: 30, 
                endIndent: 30, 
              ),
              const SizedBox(height: 15),
              
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Text(
                      hadithContent,
                      textAlign: TextAlign.center, 
                      textDirection: TextDirection.rtl, 
                      style: TextStyle(
                        fontSize: 22,
                        height: 1.8, 
                        color: isDark ? const Color(0xFFF8B825) : Colors.black, 
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}