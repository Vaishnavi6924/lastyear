// import 'package:flutter/material.dart';
// import 'app_drawer.dart';

// class LanguagePage extends StatefulWidget {
//   const LanguagePage({super.key});

//   @override
//   State<LanguagePage> createState() => _LanguagePageState();
// }

// class _LanguagePageState extends State<LanguagePage> {
//   String? selectedLang = 'English';

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Change Language')),
//       drawer: const AppDrawer(),
//       body: Column(
//         children: [
//           RadioListTile<String>(
//             value: 'English',
//             groupValue: selectedLang,
//             title: const Text('English'),
//             onChanged: (val) => setState(() => selectedLang = val),
//           ),
//           RadioListTile<String>(
//             value: 'Hindi',
//             groupValue: selectedLang,
//             title: const Text('Hindi'),
//             onChanged: (val) => setState(() => selectedLang = val),
//           ),
//           RadioListTile<String>(
//             value: 'Marathi',
//             groupValue: selectedLang,
//             title: const Text('Marathi'),
//             onChanged: (val) => setState(() => selectedLang = val),
//           ),
//         ],
//       ),
//     );
//   }
// }




// import 'package:flutter/material.dart';

// class LanguagePage extends StatelessWidget {
//   const LanguagePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final languages = ['English', 'Hindi', 'Marathi'];

//     return Scaffold(
//       appBar: AppBar(title: const Text('Change Language')),
//       body: ListView.builder(
//         itemCount: languages.length,
//         itemBuilder: (context, index) {
//           return ListTile(
//             leading: const Icon(Icons.language),
//             title: Text(languages[index]),
//             onTap: () {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('${languages[index]} selected!')),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }









import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// 🌐 Language Provider (to manage selected language globally)
class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = 'English';

  String get currentLanguage => _currentLanguage;

  void changeLanguage(String newLang) {
    _currentLanguage = newLang;
    notifyListeners();
  }
}

/// ✅ LanguagePage — Attractive UI + Dynamic Language Change
class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> languages = [
    {'name': 'English', 'flag': '🇬🇧'},
    {'name': 'Hindi', 'flag': '🇮🇳'},
    {'name': 'Marathi', 'flag': '🇮🇳'},
  ];

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  String selectedLanguage = 'English';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..forward();
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeLanguage(String language) {
    setState(() {
      selectedLanguage = language;
    });

    // In real use case, update provider or app state
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$language selected!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Language'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFF8FAFC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: languages.length,
            itemBuilder: (context, index) {
              final lang = languages[index];
              final isSelected = lang['name'] == selectedLanguage;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blueAccent : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: Text(
                    lang['flag'],
                    style: const TextStyle(fontSize: 26),
                  ),
                  title: Text(
                    lang['name'],
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle,
                          color: Colors.white, size: 26)
                      : const Icon(Icons.language, color: Colors.blueAccent),
                  onTap: () {
                    _changeLanguage(lang['name']);
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
