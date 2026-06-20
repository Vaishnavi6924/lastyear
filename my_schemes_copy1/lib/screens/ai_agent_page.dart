// import 'package:flutter/material.dart';
// import '../services/openai_service.dart';

// class AIAgentPage extends StatefulWidget {
//   const AIAgentPage({super.key});

//   @override
//   State<AIAgentPage> createState() => _AIAgentPageState();
// }

// class _AIAgentPageState extends State<AIAgentPage> {
//   final AIService _aiService = AIService();
//   final TextEditingController _controller = TextEditingController();
//   final List<Map<String, String>> _messages = [];

//   bool _isLoading = false;

//   void _sendMessage() async {
//     final text = _controller.text.trim();
//     if (text.isEmpty) return;

//     setState(() {
//       _messages.add({"sender": "user", "text": text});
//       _controller.clear();
//       _isLoading = true;
//     });

//     final response = await _aiService.getAIResponse(text);

//     setState(() {
//       _messages.add({"sender": "ai", "text": response});
//       _isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('AI Assistant'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: _messages.length,
//               itemBuilder: (context, index) {
//                 final msg = _messages[index];
//                 final isUser = msg["sender"] == "user";
//                 return Align(
//                   alignment:
//                       isUser ? Alignment.centerRight : Alignment.centerLeft,
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(vertical: 6),
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: isUser
//                           ? Colors.blueAccent
//                           : Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       msg["text"]!,
//                       style: TextStyle(
//                         color: isUser ? Colors.white : Colors.black87,
//                         fontSize: 15,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           if (_isLoading) const LinearProgressIndicator(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             color: Colors.white,
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: const InputDecoration(
//                       hintText: "Ask about government schemes...",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 IconButton(
//                   onPressed: _sendMessage,
//                   icon: const Icon(Icons.send, color: Colors.blueAccent),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
