// import 'package:flutter/material.dart';
// import 'app_drawer.dart';

// class BookmarksPage extends StatelessWidget {
//   const BookmarksPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Saved Schemes')),
//       drawer: const AppDrawer(),
//       body: const Center(child: Text('Your bookmarked schemes will appear here.')),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'app_drawer.dart';

// ✅ Global list to hold bookmarked schemes
List<String> savedSchemes = [];

class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Schemes'),
        backgroundColor: Colors.blueAccent,
        elevation: 4,
        centerTitle: true,
      ),
      drawer: const AppDrawer(),

      // ✅ Removed the old "Center Text" line and replaced with real UI
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFF8FAFC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: savedSchemes.isEmpty
            ? _buildEmptyState()
            : _buildSavedSchemesList(),
      ),
    );
  }

  /// 🩵 Empty State UI when there are no saved schemes
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_border, size: 90, color: Colors.blueAccent.shade200),
          const SizedBox(height: 20),
          const Text(
            'No schemes saved yet!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          const Text(
            'Bookmark eligible schemes to see them here.',
            style: TextStyle(fontSize: 16, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  /// 💙 Shows all saved schemes in stylish animated cards
  Widget _buildSavedSchemesList() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: ListView.builder(
        itemCount: savedSchemes.length,
        itemBuilder: (context, index) {
          final scheme = savedSchemes[index];
          return AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              leading: const Icon(Icons.bookmark, color: Colors.blueAccent, size: 30),
              title: Text(
                scheme,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              subtitle: const Text(
                "Bookmarked Scheme",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () {
                  setState(() {
                    savedSchemes.removeAt(index);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Removed "$scheme" from saved schemes'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.redAccent,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ✅ Call this function anywhere (like in EligibilityPage) to save a scheme
void saveScheme(String schemeName, BuildContext context) {
  if (!savedSchemes.contains(schemeName)) {
    savedSchemes.add(schemeName);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved "$schemeName" successfully!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"$schemeName" already saved.'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
