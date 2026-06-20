// import 'package:flutter/material.dart';
// import 'app_drawer.dart';

// class NewsPage extends StatelessWidget {
//   const NewsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final newsList = [
//       'PM Launches New Farmer Support Scheme',
//       'New Housing Initiative Announced',
//       'Government Launches Startup India 2.0',
//     ];
//     return Scaffold(
//       appBar: AppBar(title: const Text('Latest Updates')),
//       drawer: const AppDrawer(),
//       body: ListView.builder(
//         itemCount: newsList.length,
//         itemBuilder: (context, i) => Card(
//           margin: const EdgeInsets.all(10),
//           child: ListTile(
//             leading: const Icon(Icons.article),
//             title: Text(newsList[i]),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'app_drawer.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  final newsList = [
    '🌾 PM Launches New Farmer Support Scheme',
    '🏠 New Housing Initiative Announced',
    '🚀 Government Launches Startup India 2.0',
    '📚 National Education Digital Mission Expanded',
    '💼 Skill India Program Adds 5 Lakh New Jobs',
    '💰 Digital Payment Awareness Drive Announced',
    '🌍 India to Host Global Innovation Summit 2025',
    '🧑‍🔬 AI and Robotics Research Fund Opened',
    '👩‍⚕️ Free Health Check-up Camps for Rural Areas',
    '🔋 Major Push for Green Energy and EV Adoption',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latest Updates'),
        centerTitle: true,
        elevation: 4,
        backgroundColor: Colors.blueAccent,
      ),
      drawer: const AppDrawer(),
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
            itemCount: newsList.length,
            itemBuilder: (context, i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  gradient: const LinearGradient(
                    colors: [Colors.white, Color(0xFFE3F2FD)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.blueAccent,
                    child: Icon(Icons.article, color: Colors.white, size: 24),
                  ),
                  title: Text(
                    newsList[i],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: Colors.blueAccent,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Opening news: ${newsList[i].split(" ")[1]}...',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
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
