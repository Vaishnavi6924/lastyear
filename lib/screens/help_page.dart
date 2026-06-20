


// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// class HelpPage extends StatelessWidget {
//   const HelpPage({super.key});

//   void _callSupport() async {
//     const phoneNumber = 'tel:+918180955258';
//     if (await canLaunchUrl(Uri.parse(phoneNumber))) {
//       await launchUrl(Uri.parse(phoneNumber));
//     }
//   }

//   void _emailSupport() async {
//     final Uri emailUri = Uri(
//       scheme: 'mailto',
//       path: 'ramtekeharshada226@gmail.com',
//       query: 'subject=Support%20Request',
//     );
//     if (await canLaunchUrl(emailUri)) {
//       await launchUrl(emailUri);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         title: const Text('Help & Support', style: TextStyle(fontWeight: FontWeight.bold)),
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(20),
//             child: AnimatedContainer(
//               duration: const Duration(seconds: 1),
//               curve: Curves.easeInOut,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.9),
//                 borderRadius: BorderRadius.circular(25),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 12,
//                     offset: const Offset(2, 6),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   // 🌀 Animated Icon Header
//                   AnimatedHelpIcon(),
//                   const SizedBox(height: 20),

//                   const Text(
//                     'Need Assistance?',
//                     style: TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.deepPurple,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   const Text(
//                     'We are here to help! Reach out using any of the options below:',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontSize: 16, color: Colors.black87),
//                   ),
//                   const SizedBox(height: 30),

//                   // 📞 Call Button
//                   AnimatedButton(
//                     onTap: _callSupport,
//                     icon: Icons.phone,
//                     label: "Call Helpline",
//                     color: Colors.green,
//                   ),
//                   const SizedBox(height: 16),

//                   // ✉️ Email Button
//                   AnimatedButton(
//                     onTap: _emailSupport,
//                     icon: Icons.email,
//                     label: "Email Support",
//                     color: Colors.blueAccent,
//                   ),

//                   const SizedBox(height: 20),
//                   const Divider(thickness: 1, color: Colors.grey),
//                   const SizedBox(height: 10),
//                   const Text(
//                     "We typically respond within 24 hours.",
//                     style: TextStyle(fontSize: 14, color: Colors.black54),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// //////////////////////////////////////////////////////
// // 🔹 Animated Icon Widget (Glow + Pulse Animation)
// //////////////////////////////////////////////////////
// class AnimatedHelpIcon extends StatefulWidget {
//   const AnimatedHelpIcon({super.key});

//   @override
//   State<AnimatedHelpIcon> createState() => _AnimatedHelpIconState();
// }

// class _AnimatedHelpIconState extends State<AnimatedHelpIcon>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ScaleTransition(
//       scale: Tween(begin: 0.9, end: 1.1).animate(
//         CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//       ),
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           gradient: const LinearGradient(
//             colors: [Colors.blueAccent, Colors.deepPurple],
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.deepPurple.withOpacity(0.5),
//               blurRadius: 15,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: const Icon(Icons.support_agent, color: Colors.white, size: 60),
//       ),
//     );
//   }
// }

// //////////////////////////////////////////////////////
// // 🔹 Animated Button Widget
// //////////////////////////////////////////////////////
// class AnimatedButton extends StatefulWidget {
//   final VoidCallback onTap;
//   final IconData icon;
//   final String label;
//   final Color color;

//   const AnimatedButton({
//     super.key,
//     required this.onTap,
//     required this.icon,
//     required this.label,
//     required this.color,
//   });

//   @override
//   State<AnimatedButton> createState() => _AnimatedButtonState();
// }

// class _AnimatedButtonState extends State<AnimatedButton>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _onTapDown(TapDownDetails details) => _controller.forward();
//   void _onTapUp(TapUpDetails details) => _controller.reverse();

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: _onTapDown,
//       onTapUp: _onTapUp,
//       onTap: widget.onTap,
//       child: ScaleTransition(
//         scale: Tween(begin: 1.0, end: 0.95).animate(
//           CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//         ),
//         child: Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(vertical: 15),
//           decoration: BoxDecoration(
//             color: widget.color,
//             borderRadius: BorderRadius.circular(15),
//             boxShadow: [
//               BoxShadow(
//                 color: widget.color.withOpacity(0.4),
//                 blurRadius: 10,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(widget.icon, color: Colors.white),
//               const SizedBox(width: 10),
//               Text(
//                 widget.label,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 1,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  void _callSupport() async {
    const phoneNumber = 'tel:+918180955258';
    if (await canLaunchUrl(Uri.parse(phoneNumber))) {
      await launchUrl(Uri.parse(phoneNumber));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Help & Support',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0F7FA), Color(0xFFB3E5FC)], // 🌤️ Light blue gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: AnimatedContainer(
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueGrey.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(2, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // 🌀 Animated Icon Header
                  const AnimatedHelpIcon(),
                  const SizedBox(height: 20),

                  const Text(
                    'Need Assistance?',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'We are here to help! Reach out using the option below:',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  const SizedBox(height: 30),

                  // 📞 Call Button only
                  AnimatedButton(
                    onTap: _callSupport,
                    icon: Icons.phone,
                    label: "Call Helpline",
                    color: Colors.lightBlueAccent,
                  ),

                  const SizedBox(height: 25),
                  const Divider(thickness: 1, color: Colors.grey),
                  const SizedBox(height: 10),
                  const Text(
                    "We typically respond immediately during working hours.",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// 🔹 Animated Icon Widget (Glow + Pulse Animation)
//////////////////////////////////////////////////////
class AnimatedHelpIcon extends StatefulWidget {
  const AnimatedHelpIcon({super.key});

  @override
  State<AnimatedHelpIcon> createState() => _AnimatedHelpIconState();
}

class _AnimatedHelpIconState extends State<AnimatedHelpIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(begin: 0.9, end: 1.1).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.cyan],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.cyanAccent.withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: const Icon(Icons.support_agent, color: Colors.white, size: 60),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// 🔹 Animated Button Widget
//////////////////////////////////////////////////////
class AnimatedButton extends StatefulWidget {
  final VoidCallback onTap;
  final IconData icon;
  final String label;
  final Color color;

  const AnimatedButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: Tween(begin: 1.0, end: 0.95).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: Colors.white),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
