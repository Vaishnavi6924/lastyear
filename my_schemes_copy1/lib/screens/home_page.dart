import 'package:flutter/material.dart';
import 'dart:async';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> domains = [
    'Education',
    'Agriculture',
    'Business & Entrepreneurship',
    'Housing & Shelter',
    'Sports & Culture',
    'Travel & Tourism',
    'Women & Child Welfare',
    'Transport & Infrastructure',
    'Health & Wellness',
    'Science & Innovation',
    'User Profile',
  ];

  final List<IconData> domainIcons = [
    Icons.school,
    Icons.agriculture,
    Icons.business_center,
    Icons.house,
    Icons.sports_soccer,
    Icons.travel_explore,
    Icons.family_restroom,
    Icons.directions_bus,
    Icons.health_and_safety,
    Icons.science,
    Icons.person,
  ];

  final List<Color> iconColors = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.brown,
    Colors.redAccent,
    Colors.purple,
    Colors.pinkAccent,
    Colors.indigo,
    Colors.teal,
    Colors.amber,
    Colors.deepPurple,
  ];

  final List<String> images = [
    'https://tse4.mm.bing.net/th/id/OIP.1pseQZ-EViAysvjpQFSTVwHaEN?pid=Api&P=0&h=180',
    'https://tse4.mm.bing.net/th/id/OIP.DCALuAaV4OBrMD14Huwc9gHaEH?pid=Api&P=0&h=180',
    'https://tse3.mm.bing.net/th/id/OIP.GFvzMt3nRqcWSjS3PxWibQHaE8?pid=Api&P=0&h=180',
    'https://tse3.mm.bing.net/th/id/OIP.lmkSMYTNfhrydA7zcKu1kQHaDS?pid=Api&P=0&h=180',
    'https://tse2.mm.bing.net/th/id/OIP.5ndHnmOmjqO2UjnTfbAPEgHaEO?pid=Api&P=0&h=180',
    'https://tse4.mm.bing.net/th/id/OIP.DZyN64yf75z7vXuDlDdk9AHaE8?pid=Api&P=0&h=180',
    'https://tse4.mm.bing.net/th/id/OIP._cHm9qBphRA-wnyxHYZO8AHaE7?pid=Api&P=0&h=180',
    'https://tse2.mm.bing.net/th/id/OIP.2EGo39FjNPHmU1gTiyrfBQHaEK?pid=Api&P=0&h=180',
    'https://tse2.mm.bing.net/th/id/OIP.HDPHSxz9aYJ6LVr0SIAcPgHaEJ?pid=Api&P=0&h=180',
    'https://tse1.mm.bing.net/th/id/OIP.nWLummHWR0jS1MbQBmk3xgHaEK?pid=Api&P=0&h=180',
    'https://cdn-icons-png.flaticon.com/512/3135/3135715.png', // Profile placeholder
  ];

  int _currentIndex = 0;
  late PageController _pageController;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentIndex < images.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue[800],
        title: const Text(
          'Centralized Government Portal',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          // 👤 Profile Button
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),

          // 🚪 Logout Button
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),

      // 🔹 Main Body
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 Search Bar
            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 8,
                    offset: const Offset(2, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                  hintText: 'Search for schemes or domains...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            // 🔹 Image Carousel
            SizedBox(
              height: 180,
              child: PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      alignment: Alignment.bottomLeft,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black54, Colors.transparent],
                        ),
                      ),
                      child: Text(
                        domains[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // 🔹 Domains Grid
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: domains.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      switch (index) {
                        case 0:
                          Navigator.pushNamed(context, '/education');
                          break;
                        case 1:
                          Navigator.pushNamed(context, '/agriculture');
                          break;
                        case 2:
                          Navigator.pushNamed(context, '/business');
                          break;
                        case 3:
                          Navigator.pushNamed(context, '/housing');
                          break;
                        case 4:
                          Navigator.pushNamed(context, '/sports');
                          break;
                        case 5:
                          Navigator.pushNamed(context, '/travel');
                          break;
                        case 6:
                          Navigator.pushNamed(context, '/women');
                          break;
                        case 7:
                          Navigator.pushNamed(context, '/transport');
                          break;
                        case 8:
                          Navigator.pushNamed(context, '/health');
                          break;
                        case 9:
                          Navigator.pushNamed(context, '/science');
                          break;
                        case 10:
                          Navigator.pushNamed(context, '/profile');
                          break;
                      }
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: iconColors[index],
                          child: Icon(
                            domainIcons[index],
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          domains[index],
                          style: const TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // 🔹 Agentic AI Floating Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/ai'); // navigate to AI page
        },
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.smart_toy, color: Colors.white),
      ),
    );
  }
}
