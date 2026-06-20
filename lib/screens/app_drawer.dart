// import 'package:flutter/material.dart';

// class AppDrawer extends StatelessWidget {
//   final String? currentPage; // To highlight the current active page
//   const AppDrawer({super.key, this.currentPage});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF3A7BD5), Color(0xFF00D2FF)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Column(
//           children: [
//             // 🌈 Custom Curved Header
//             ClipPath(
//               clipper: CurvedHeaderClipper(),
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.only(top: 60, bottom: 30),
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xFF283E51), Color(0xFF485563)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black26,
//                       blurRadius: 6,
//                       offset: Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     // 🟢 Animated glowing avatar
//                     AnimatedAvatar(
//                       imagePath: 'assets/profile.jpg',
//                     ),
//                     const SizedBox(height: 12),
//                     const Text(
//                       'Vaishnavi Vaidya',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const Text(
//                       'vaishnavi@example.com',
//                       style: TextStyle(
//                         color: Colors.white70,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // 📋 Navigation List
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.9),
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(30),
//                     topRight: Radius.circular(30),
//                   ),
//                 ),
//                 child: ListView(
//                   padding: EdgeInsets.zero,
//                   children: [
//                     _drawerItem(context, Icons.home, 'Home', '/home'),
//                     _drawerItem(context, Icons.assignment, 'Eligibility Checker', '/eligibility'),
//                     _drawerItem(context, Icons.smart_toy, 'AI Assistant', '/chatbot'),
//                     _drawerItem(context, Icons.favorite, 'Saved Schemes', '/bookmarks'),
//                     _drawerItem(context, Icons.article, 'Latest Updates', '/news'),
//                     _drawerItem(context, Icons.info_outline, 'About Us', '/about'),

//                     const Divider(),

//                     _drawerItem(context, Icons.settings, 'Settings', '/settings'),
//                     _drawerItem(context, Icons.language, 'Change Language', '/language'),
//                     _drawerItem(context, Icons.feedback, 'Feedback', '/feedback'),
//                     _drawerItem(context, Icons.help_outline, 'Help & Support', '/help'),

//                     const Divider(),

//                     ListTile(
//                       leading: const Icon(Icons.logout, color: Colors.redAccent),
//                       title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
//                       onTap: () {
//                         Navigator.pushReplacementNamed(context, '/login');
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Drawer Item with ripple & active highlight
//   Widget _drawerItem(BuildContext context, IconData icon, String title, String route) {
//     final bool isActive = ModalRoute.of(context)?.settings.name == route;

//     return InkWell(
//       onTap: route.isNotEmpty
//           ? () {
//               Navigator.pushNamed(context, route);
//             }
//           : null,
//       splashColor: Colors.blueAccent.withOpacity(0.2),
//       child: Container(
//         decoration: BoxDecoration(
//           color: isActive ? Colors.blueAccent.withOpacity(0.1) : Colors.transparent,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: Row(
//           children: [
//             Icon(icon, color: isActive ? Colors.blueAccent : Colors.black87),
//             const SizedBox(width: 10),
//             Text(
//               title,
//               style: TextStyle(
//                 color: isActive ? Colors.blueAccent : Colors.black87,
//                 fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // 🎨 Custom curved header clipper
// class CurvedHeaderClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(0, size.height - 40);
//     path.quadraticBezierTo(
//       size.width / 2,
//       size.height,
//       size.width,
//       size.height - 40,
//     );
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

// // 🌟 Animated glowing avatar widget
// class AnimatedAvatar extends StatefulWidget {
//   final String imagePath;
//   const AnimatedAvatar({super.key, required this.imagePath});

//   @override
//   State<AnimatedAvatar> createState() => _AnimatedAvatarState();
// }

// class _AnimatedAvatarState extends State<AnimatedAvatar>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         AnimationController(vsync: this, duration: const Duration(seconds: 3))
//           ..repeat(reverse: true);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (_, __) {
//         return Container(
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.white.withOpacity(0.5),
//                 blurRadius: 10 + (_controller.value * 10),
//                 spreadRadius: 3 + (_controller.value * 3),
//               ),
//             ],
//           ),
//           child: CircleAvatar(
//             radius: 40,
//             backgroundImage: AssetImage(widget.imagePath),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String? currentPage; // To highlight the current active page
  const AppDrawer({super.key, this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3A7BD5), Color(0xFF00D2FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // 🌈 Custom Curved Header
            ClipPath(
              clipper: CurvedHeaderClipper(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 60, bottom: 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF283E51), Color(0xFF485563)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // 🟢 Animated glowing avatar
                    AnimatedAvatar(imagePath: 'assets/profile.jpg'),
                    const SizedBox(height: 12),
                    const Text(
                      'Vaishnavi Vaidya',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'vaishnavi@gmail.com',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),

            // 📋 Navigation List
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _drawerItem(context, Icons.home, 'Home', '/home'),
                    _drawerItem(
                      context,
                      Icons.assignment,
                      'Eligibility Checker',
                      '/eligibility',
                    ),
                    // Removed AI Assistant item 👇
                    // _drawerItem(context, Icons.smart_toy, 'AI Assistant', '/chatbot'),
                    // _drawerItem(
                    //   context,
                    //   Icons.favorite,
                    //   'Saved Schemes',
                    //   '/bookmarks',
                    // ),
                    _drawerItem(
                      context,
                      Icons.article,
                      'Latest Updates',
                      '/news',
                    ),
                    _drawerItem(
                      context,
                      Icons.info_outline,
                      'About Us',
                      '/about',
                    ),

                    const Divider(),

                    _drawerItem(
                      context,
                      Icons.settings,
                      'Settings',
                      '/settings',
                    ),
                    _drawerItem(
                      context,
                      Icons.language,
                      'Change Language',
                      '/language',
                    ),
                    _drawerItem(
                      context,
                      Icons.feedback,
                      'Feedback',
                      '/feedback',
                    ),
                    _drawerItem(
                      context,
                      Icons.help_outline,
                      'Help & Support',
                      '/help',
                    ),

                    const Divider(),

                    ListTile(
                      leading: const Icon(
                        Icons.logout,
                        color: Colors.redAccent,
                      ),
                      title: const Text(
                        'Logout',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Drawer Item with ripple & active highlight
  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String title,
    String route,
  ) {
    final bool isActive = ModalRoute.of(context)?.settings.name == route;

    return InkWell(
      onTap:
          route.isNotEmpty
              ? () {
                Navigator.pushNamed(context, route);
              }
              : null,
      splashColor: Colors.blueAccent.withOpacity(0.2),
      child: Container(
        decoration: BoxDecoration(
          color:
              isActive
                  ? Colors.blueAccent.withOpacity(0.1)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: isActive ? Colors.blueAccent : Colors.black87),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                color: isActive ? Colors.blueAccent : Colors.black87,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🎨 Custom curved header clipper
class CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// 🌟 Animated glowing avatar widget
class AnimatedAvatar extends StatefulWidget {
  final String imagePath;
  const AnimatedAvatar({super.key, required this.imagePath});

  @override
  State<AnimatedAvatar> createState() => _AnimatedAvatarState();
}

class _AnimatedAvatarState extends State<AnimatedAvatar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.5),
                blurRadius: 10 + (_controller.value * 10),
                spreadRadius: 3 + (_controller.value * 3),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(widget.imagePath),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
