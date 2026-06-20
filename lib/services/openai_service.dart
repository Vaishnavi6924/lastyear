// // import 'dart:convert';
// // import 'package:http/http.dart' as http;

// // class AIService {
// //   final String apiKey = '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';

// //   Future<String> getAIResponse(String userQuery) async {
// //     final response = await http.post(
// //       Uri.parse("https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$apiKey"),
// //       headers: {"Content-Type": "application/json"},
// //       body: jsonEncode({
// //         "contents": [
// //           {
// //             "parts": [
// //               {"text": "You are an assistant for a government schemes portal. $userQuery"}
// //             ]
// //           }
// //         ]
// //       }),
// //     );

// //     if (response.statusCode == 200) {
// //       final data = jsonDecode(response.body);
// //       return data["candidates"][0]["content"]["parts"][0]["text"];
// //     } else {
// //       return "Sorry, I'm having trouble connecting to the AI service.";
// //     }
// //   }
// // }




// import 'package:http/http.dart' as http;
// import 'dart:convert';

// const apiKey = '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';

// Future<String> getAIResponse(String prompt) async {
//   final url = Uri.parse('https://api.openai.com/v1/chat/completions');
//   final response = await http.post(
//     url,
//     headers: {
//       'Content-Type': 'application/json',
//       'Authorization': 'Bearer $apiKey',
//     },
//     body: jsonEncode({
//       "model": "gpt-4o-mini",
//       "messages": [
//         {"role": "system", "content": "You are an AI agent for government services."},
//         {"role": "user", "content": prompt}
//       ]
//     }),
//   );

//   if (response.statusCode == 200) {
//     final data = jsonDecode(response.body);
//     return data['choices'][0]['message']['content'];
//   } else {
//     throw Exception('Failed to get response: ${response.body}');
//   }
// }



import 'dart:convert';
import 'package:http/http.dart' as http;

const apiKey = 'sk-...xscA'; // Replace with your key

class AIService {
  Future<String> getAIResponse(String prompt) async {
    final url = Uri.parse('https://api.openai.com/v1/chat/completions');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode({
        "model": "gpt-4o-mini",
        "messages": [
          {"role": "system", "content": "You are an AI agent for government services."},
          {"role": "user", "content": prompt}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      throw Exception('Failed to get response: ${response.body}');
    }
  }
}


// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class AIService {
//   final String baseUrl; // your backend URL

//   AIService({required this.baseUrl});

//   Future<String> sendMessage(String userMessage) async {
//     final url = Uri.parse('$baseUrl/api/chat');

//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         "messages": [
//           {"role": "user", "content": userMessage}
//         ]
//       }),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['choices'][0]['message']['content'];
//     } else {
//       throw Exception('Failed: ${response.statusCode}');
//     }
//   }
// }
