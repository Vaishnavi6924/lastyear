// // import 'package:flutter/material.dart';
// // //import '../services/openai_service.dart'; // the file where getAIResponse() is defined
// // //import 'package:my_schemes_copy1/services/openai_service.dart';
// // import 'package:my_schemes_copy1/services/openai_service.dart';


// // class AIAssistantPage extends StatefulWidget {
// //   const AIAssistantPage({super.key});

// //   @override
// //   State<AIAssistantPage> createState() => _AIAssistantPageState();
// // }

// // class _AIAssistantPageState extends State<AIAssistantPage> {
// //   final TextEditingController _controller = TextEditingController();
// //   String _response = "";
// //   bool _loading = false;

// //   Future<void> _sendQuery() async {
// //     final query = _controller.text.trim();
// //     if (query.isEmpty) return;

// //     setState(() {
// //       _loading = true;
// //       _response = "";
// //     });

// //     final reply = await getAIResponse(query);

// //     setState(() {
// //       _loading = false;
// //       _response = reply;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('AI Government Assistant'),
// //         backgroundColor: Colors.blueAccent,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           children: [
// //             TextField(
// //               controller: _controller,
// //               decoration: InputDecoration(
// //                 hintText: 'Ask about government schemes...',
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //                 suffixIcon: IconButton(
// //                   icon: const Icon(Icons.send, color: Colors.blueAccent),
// //                   onPressed: _sendQuery,
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 20),
// //             if (_loading)
// //               const CircularProgressIndicator()
// //             else if (_response.isNotEmpty)
// //               Expanded(
// //                 child: SingleChildScrollView(
// //                   child: Container(
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[200],
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                     child: Text(
// //                       _response,
// //                       style: const TextStyle(fontSize: 16),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import '../services/openai_service.dart';

// class AIAssistantPage extends StatefulWidget {
//   const AIAssistantPage({super.key});

//   @override
//   State<AIAssistantPage> createState() => _AIAssistantPageState();
// }

// class _AIAssistantPageState extends State<AIAssistantPage> {
//   final TextEditingController _controller = TextEditingController();
//   final AIService _aiService = AIService(); // Using the class-based service
//   String _response = "";
//   bool _loading = false;

//   Future<void> _sendQuery() async {
//     final query = _controller.text.trim();
//     if (query.isEmpty) return;

//     setState(() {
//       _loading = true;
//       _response = "";
//     });

//     try {
//       final reply = await _aiService.getAIResponse(query);

//       setState(() {
//         _loading = false;
//         _response = reply;
//       });
//     } catch (e) {
//       setState(() {
//         _loading = false;
//         _response = "Error: $e";
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('AI Government Assistant'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _controller,
//               decoration: InputDecoration(
//                 hintText: 'Ask about government schemes...',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.send, color: Colors.blueAccent),
//                   onPressed: _sendQuery,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             if (_loading)
//               const CircularProgressIndicator()
//             else if (_response.isNotEmpty)
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[200],
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       _response,
//                       style: const TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
