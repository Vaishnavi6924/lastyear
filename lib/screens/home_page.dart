import 'package:flutter/material.dart';
import 'dart:async';

import 'package:my_schemes_copy1/data/all_schemes.dart';
import 'package:my_schemes_copy1/scheme_model.dart';
import 'package:my_schemes_copy1/screens/app_drawer.dart';

class _SchemeSearchItem {
  final String title;
  final String details;
  final String benefits;
  final String eligibility;
  final String applyLink;
  final String domain;
  final String audience;

  const _SchemeSearchItem({
    required this.title,
    required this.details,
    required this.benefits,
    required this.eligibility,
    required this.applyLink,
    required this.domain,
    required this.audience,
  });

  factory _SchemeSearchItem.fromScheme(
    SchemeModel scheme, {
    required String domain,
    required String audience,
  }) {
    return _SchemeSearchItem(
      title: scheme.title,
      details: scheme.details,
      benefits: scheme.benefits,
      eligibility: scheme.eligibility,
      applyLink: scheme.applyLink,
      domain: domain,
      audience: audience,
    );
  }

  bool matches(String query, String filter) {
    final normalizedQuery = query.trim().toLowerCase();
    final normalizedFilter = filter.toLowerCase();
    final matchesFilter =
        filter == 'All' ||
        audience.toLowerCase().contains(normalizedFilter) ||
        domain.toLowerCase().contains(normalizedFilter) ||
        _searchableText.contains(normalizedFilter);
    final matchesQuery =
        normalizedQuery.isEmpty || _searchableText.contains(normalizedQuery);

    return matchesFilter && matchesQuery;
  }

  String get _searchableText {
    return [
      title,
      details,
      benefits,
      eligibility,
      domain,
      audience,
    ].join(' ').toLowerCase();
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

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
  ];

  late final List<_SchemeSearchItem> _schemeCatalog = [
    ...allSchemes.map(
      (scheme) => _SchemeSearchItem.fromScheme(
        scheme,
        domain: 'Education',
        audience: 'Students',
      ),
    ),
    const _SchemeSearchItem(
      title: 'PM Kisan Samman Nidhi',
      details: 'Income support scheme providing yearly assistance to farmers.',
      benefits: 'Direct financial support for eligible farmer families.',
      eligibility: 'Small and marginal farmer families.',
      applyLink: 'https://pmkisan.gov.in/',
      domain: 'Agriculture',
      audience: 'Farmers',
    ),
    const _SchemeSearchItem(
      title: 'Soil Health Card Scheme',
      details: 'Provides soil quality reports and crop-wise recommendations.',
      benefits: 'Helps farmers improve soil health and crop productivity.',
      eligibility: 'Farmers with cultivable land.',
      applyLink: 'https://soilhealth.dac.gov.in/',
      domain: 'Agriculture',
      audience: 'Farmers',
    ),
    const _SchemeSearchItem(
      title: 'Pradhan Mantri Fasal Bima Yojana',
      details: 'Crop insurance scheme for protection against crop loss.',
      benefits: 'Insurance support for notified crops and risks.',
      eligibility: 'Farmers growing notified crops.',
      applyLink: 'https://pmfby.gov.in/',
      domain: 'Agriculture',
      audience: 'Farmers',
    ),
    const _SchemeSearchItem(
      title: 'Beti Bachao Beti Padhao',
      details:
          'Supports protection, education, and empowerment of girl children.',
      benefits: 'Awareness and coordinated support for girls and families.',
      eligibility: 'Women, girls, and families.',
      applyLink: 'https://wcd.nic.in/bbbp-schemes',
      domain: 'Women & Child Welfare',
      audience: 'Women',
    ),
    const _SchemeSearchItem(
      title: 'One Stop Centre Scheme',
      details: 'Support services for women affected by violence.',
      benefits: 'Medical, legal, police, counselling, and shelter support.',
      eligibility: 'Women victims of violence.',
      applyLink: 'https://wcd.nic.in/schemes/one-stop-centre-scheme-1',
      domain: 'Women & Child Welfare',
      audience: 'Women',
    ),
    const _SchemeSearchItem(
      title: 'Working Women Hostel Scheme',
      details: 'Safe and affordable accommodation for working women.',
      benefits: 'Hostel facilities and day care support where available.',
      eligibility: 'Working women and women in training.',
      applyLink: 'https://wcd.nic.in/schemes/working-women-hostel',
      domain: 'Women & Child Welfare',
      audience: 'Women',
    ),
    const _SchemeSearchItem(
      title: 'Startup India Scheme',
      details: 'Supports startups with recognition, learning, and incentives.',
      benefits: 'Compliance support, tax benefits, and funding access.',
      eligibility: 'Eligible startups and entrepreneurs.',
      applyLink: 'https://www.startupindia.gov.in/',
      domain: 'Business & Entrepreneurship',
      audience: 'Entrepreneurs',
    ),
    const _SchemeSearchItem(
      title: 'Mudra Loan Scheme',
      details: 'Loans for small businesses and micro enterprises.',
      benefits:
          'Collateral-free finance under Shishu, Kishor, and Tarun categories.',
      eligibility: 'Small business owners and entrepreneurs.',
      applyLink: 'https://www.mudra.org.in/',
      domain: 'Business & Entrepreneurship',
      audience: 'Entrepreneurs',
    ),
    const _SchemeSearchItem(
      title: 'Ayushman Bharat PM-JAY',
      details: 'Health assurance cover for eligible families.',
      benefits: 'Cashless secondary and tertiary care hospitalization.',
      eligibility: 'Eligible low-income families as per scheme criteria.',
      applyLink: 'https://pmjay.gov.in/',
      domain: 'Health & Wellness',
      audience: 'Health',
    ),
    const _SchemeSearchItem(
      title: 'Janani Suraksha Yojana',
      details: 'Safe motherhood intervention for pregnant women.',
      benefits: 'Cash assistance and institutional delivery support.',
      eligibility: 'Eligible pregnant women.',
      applyLink: 'https://nhm.gov.in/',
      domain: 'Health & Wellness',
      audience: 'Women Health',
    ),
  ];

  int _currentIndex = 0;
  bool _isDarkMode = false;
  late PageController _pageController;
  late Timer _timer;
  late AnimationController _fabAnimationController;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
    _pageController = PageController(initialPage: 0);
    _fabAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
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
    _searchController.dispose();
    _pageController.dispose();
    _timer.cancel();
    _fabAnimationController.dispose();
    super.dispose();
  }

  bool get _isSearchingOrFiltering {
    return _searchController.text.trim().isNotEmpty || _selectedFilter != 'All';
  }

  List<_SchemeSearchItem> get _filteredSchemes {
    return _schemeCatalog
        .where(
          (scheme) => scheme.matches(_searchController.text, _selectedFilter),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedTheme(
      data: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      duration: const Duration(milliseconds: 400),
      child: Scaffold(
        backgroundColor: _isDarkMode ? Colors.grey[900] : Colors.grey[100],

        // ✅ Drawer
        drawer: const AppDrawer(),

        appBar: AppBar(
          elevation: 4,
          backgroundColor: _isDarkMode ? Colors.grey[850] : Colors.blue[800],
          title: const Text(
            'BenefitHub',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: Icon(
                _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isDarkMode ? Colors.grey[800] : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(
                    color: _isDarkMode ? Colors.white : Colors.black87,
                  ),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                    hintText: 'Search for schemes or domains...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              // 🔹 Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _buildFilterChip("All"),
                    _buildFilterChip("Women"),
                    _buildFilterChip("Farmers"),
                    _buildFilterChip("Students"),
                    _buildFilterChip("Entrepreneurs"),
                    _buildFilterChip("Health"),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 Image Carousel
              SizedBox(
                height: 180,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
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
                            shadows: [
                              Shadow(color: Colors.black, blurRadius: 4),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              if (_isSearchingOrFiltering) _buildSchemeResults(),

              if (!_isSearchingOrFiltering)
                // 🔹 Domains Grid
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: domains.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1,
                        ),
                    itemBuilder: (context, index) {
                      return AnimatedScale(
                        duration: const Duration(milliseconds: 300),
                        scale: 1.0,
                        child: GestureDetector(
                          onTap: () => _navigateToDomain(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                                  _isDarkMode ? Colors.grey[800] : Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 6,
                                  offset: const Offset(2, 3),
                                ),
                              ],
                            ),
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
                                  style: TextStyle(
                                    color:
                                        _isDarkMode
                                            ? Colors.white
                                            : Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),

        // 🔹 Bottom Navigation Bar
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          backgroundColor: _isDarkMode ? Colors.grey[850] : Colors.white,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            switch (index) {
              case 0:
                break;
              case 1:
                Navigator.pushNamed(context, '/chatbot');
                break;
              case 2:
                Navigator.pushNamed(context, '/profile');
                break;
              case 3:
                Navigator.pushNamed(context, '/settings');
                break;
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Schemes'),
            BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'AI'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),

        // 🔹 Floating Action Button
        floatingActionButton: ScaleTransition(
          scale: Tween(begin: 0.9, end: 1.1).animate(
            CurvedAnimation(
              parent: _fabAnimationController,
              curve: Curves.easeInOut,
            ),
          ),
          child: FloatingActionButton(
            onPressed: () => Navigator.pushNamed(context, '/chatbot'),
            backgroundColor: Colors.blueAccent,
            child: const Icon(Icons.smart_toy, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        backgroundColor: Colors.grey[200],
        selectedColor: Colors.blue[100],
        checkmarkColor: Colors.blue[800],
        labelStyle: TextStyle(
          color: isSelected ? Colors.blue[900] : Colors.black87,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        ),
        onSelected: (val) {
          setState(() {
            _selectedFilter = label;
          });
        },
      ),
    );
  }

  Widget _buildSchemeResults() {
    final schemes = _filteredSchemes;

    if (schemes.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'No schemes found. Try another search.',
          style: TextStyle(
            color: _isDarkMode ? Colors.white70 : Colors.black54,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: schemes.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final scheme = schemes[index];

        return Card(
          elevation: 3,
          color: _isDarkMode ? Colors.grey[850] : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(
              scheme.title,
              style: TextStyle(
                color: _isDarkMode ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scheme.details,
                    style: TextStyle(
                      color: _isDarkMode ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${scheme.domain} - ${scheme.audience}',
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              final domainIndex = domains.indexOf(scheme.domain);
              if (domainIndex != -1) {
                _navigateToDomain(domainIndex);
              }
            },
          ),
        );
      },
    );
  }

  void _navigateToDomain(int index) {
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
    }
  }
}
