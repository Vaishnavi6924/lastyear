
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class AboutUsPage extends StatefulWidget {
//   const AboutUsPage({super.key});

//   @override
//   State<AboutUsPage> createState() => _AboutUsPageState();
// }

// class _AboutUsPageState extends State<AboutUsPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Widget _buildHeader() {
//     return Column(
//       children: [
//         Text(
//           "Guide & Developers",
//           style: GoogleFonts.roboto(
//             fontSize: 32,
//             fontWeight: FontWeight.w900,
//             color: const Color(0xFF2563EB),
//           ),
//         ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildGuideSection() {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ScaleTransition(
//           scale: Tween(begin: 0.9, end: 1.0).animate(
//             CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
//           ),
//           child: Container(
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               boxShadow: [
//                 BoxShadow(
//                   color: const Color(0xFF2563EB).withOpacity(0.4),
//                   blurRadius: 15,
//                 ),
//               ],
//             ),
//             child: const CircleAvatar(
//               radius: 65,
//               backgroundImage: AssetImage('assets/Shashisir.png'),
//             ),
//           ),
//         ),
//         const SizedBox(width: 30),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Prof. Shashi Bagal",
//                 style: GoogleFonts.roboto(
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold,
//                   color: const Color(0xFF2563EB),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 "Prof. Shashi Bagal is a renowned educator and mentor, dedicated to empowering students "
//                 "with technical knowledge and real-world expertise. With many years of experience in "
//                 "software development and teaching, he inspires learners to achieve excellence and "
//                 "innovate continuously.",
//                 style: GoogleFonts.roboto(
//                   fontSize: 16,
//                   color: Colors.black87,
//                   height: 1.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildDevelopersSection() {
//     final devNames = [
//       "• Vaishanvi Vaidya",
//       "• Harshada Ramteke",
//       "• Renuka Vaidya",

//     ];

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 30),
//         Text(
//           "Developers",
//           style: GoogleFonts.roboto(
//             fontSize: 24,
//             fontWeight: FontWeight.w700,
//             color: const Color(0xFF2563EB),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Text(
//           "The application has been developed by a passionate team dedicated to creating a seamless user experience.",
//           style: GoogleFonts.roboto(fontSize: 16, color: Colors.black87),
//         ),
//         const SizedBox(height: 10),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: devNames
//               .map((name) => Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 4),
//                     child: Text(
//                       name,
//                       style: GoogleFonts.roboto(
//                         fontSize: 18,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ))
//               .toList(),
//         ),
//       ],
//     );
//   }

//   Widget _buildPoweredBySection() {
//     return Column(
//       children: [
//         const SizedBox(height: 30),
//         Text(
//           "Powered by",
//           style: GoogleFonts.roboto(
//             fontSize: 20,
//             color: const Color(0xFF2563EB),
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         const SizedBox(height: 12),
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF6D28D9).withOpacity(0.3),
//                 blurRadius: 16,
//               ),
//             ],
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(20),
//             child: const Image(
//               image: AssetImage('assets/Core2web.png'),
//               height: 120,
//               width: 120,
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         title: Text(
//           'About Us',
//           style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFE3F2FD), Color(0xFFF8FAFC)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 100),
//           child: Center(
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 800),
//               curve: Curves.easeInOut,
//               padding: const EdgeInsets.all(30),
//               constraints: const BoxConstraints(maxWidth: 950),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.95),
//                 borderRadius: BorderRadius.circular(25),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 12,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildHeader(),
//                   _buildGuideSection(),
//                   _buildDevelopersSection(),
//                   _buildPoweredBySection(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }










import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUsPage extends StatefulWidget {
  const AboutUsPage({super.key});

  @override
  State<AboutUsPage> createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          "Guide & Developers",
          style: GoogleFonts.roboto(
            fontSize: 34,
            fontWeight: FontWeight.w900,
            color: const Color(0xFF2563EB),
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  Widget _buildGuideSection() {
    return Column(
      children: [
        ScaleTransition(
          scale: Tween(begin: 0.9, end: 1.0).animate(
            CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.4),
                  blurRadius: 25,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 85,
              backgroundImage: AssetImage('assets/Shashisir.png'),
            ),
          ),
        ),
        const SizedBox(height: 25),
        Text(
          "Prof. Shashi Bagal",
          style: GoogleFonts.roboto(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2563EB),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE0E7FF), Color(0xFFF0F4FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            "Prof. Shashi Bagal is a renowned educator and mentor, dedicated to empowering students "
            "with technical knowledge and real-world expertise. With many years of experience in "
            "software development and teaching, he inspires learners to achieve excellence and "
            "innovate continuously.",
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: Colors.black87,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDevelopersSection() {
    final devNames = [
      "• Vaishanvi Vaidya",
      "• Harshada Ramteke",
      "• Renuka Vaidya",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        Center(
          child: Text(
            "Developers",
            style: GoogleFonts.roboto(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1E40AF),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Text(
            "The application has been developed by a passionate team dedicated to creating a seamless user experience.",
            textAlign: TextAlign.center,
            style: GoogleFonts.roboto(fontSize: 16, color: Colors.black87),
          ),
        ),
        const SizedBox(height: 18),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE3F2FD), Color(0xFFEEF2FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: devNames
                .map((name) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        name,
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPoweredBySection() {
    return Column(
      children: [
        const SizedBox(height: 50),
        Text(
          "Powered by",
          style: GoogleFonts.roboto(
            fontSize: 22,
            color: const Color(0xFF1E3A8A),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 15),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: const LinearGradient(
              colors: [Color(0xFFDDEEFF), Color(0xFFE0E7FF)],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurpleAccent.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: const Image(
              image: AssetImage('assets/Core2web.png'),
              height: 130,
              width: 130,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'About Us',
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEEF2FF), Color(0xFFF8FAFC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 100),
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(30),
              constraints: const BoxConstraints(maxWidth: 950),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.96),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26.withOpacity(0.15),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildHeader(),
                  _buildGuideSection(),
                  _buildDevelopersSection(),
                  _buildPoweredBySection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

