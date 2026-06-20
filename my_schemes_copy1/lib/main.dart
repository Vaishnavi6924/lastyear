// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:my_schemes_copy1/screens/agriculture_page.dart';
// import 'package:my_schemes_copy1/screens/education_page.dart';
// import 'package:my_schemes_copy1/screens/finance_page.dart';
// import 'package:my_schemes_copy1/screens/health_page.dart';
// import 'package:my_schemes_copy1/screens/home_page.dart';
// import 'package:my_schemes_copy1/screens/housing_page.dart';
// import 'package:my_schemes_copy1/screens/law_page.dart';
// import 'package:my_schemes_copy1/screens/science_page.dart';
// import 'package:my_schemes_copy1/screens/sports_page.dart';
// import 'package:my_schemes_copy1/screens/transport_page.dart';
// import 'package:my_schemes_copy1/screens/travel_page.dart';
// import 'package:my_schemes_copy1/screens/user_profile_page.dart'; 



// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   Firebase.initializeApp(
//     options: FirebaseOptions(
//       apiKey: "AIzaSyDUwMJ3nF0V9OssQ6cybbecrF-C79ZqGlE",
//       appId: "1:63494319191:android:44dda0e03c4dfdca198712",
//       messagingSenderId: "63494319191",
//       projectId: "my-scheme-copy1",
//     ),
//   );
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Centralized Government Portal',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomePage(),
//       routes: {
//         '/education': (context) => EducationPage(),
//         '/health': (context) => const HealthPage(),
//         '/agriculture': (context) => const AgriculturePage(),
//         //'/business': (context) => BusinessPage(),
//         '/housing': (context) => const HousingPage(),
//         '/sports': (context) => const SportsPage(),
//         '/travel': (context) => const TravelPage(),
//         '/transport': (context) => const TransportPage(),
//         '/finance': (context) => FinancePage(),
//         '/law': (context) => LawJusticePage(),
//         '/science': (context) => const SciencePage(),
//         //'/women': (context) => WomenPage(),
//         '/profile': (context) => const UserProfilePage(), // Added profile route
//       },
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Import your screens
import 'package:my_schemes_copy1/screens/agriculture_page.dart';
import 'package:my_schemes_copy1/screens/education_page.dart';
import 'package:my_schemes_copy1/screens/finance_page.dart';
import 'package:my_schemes_copy1/screens/health_page.dart';
import 'package:my_schemes_copy1/screens/home_page.dart';
import 'package:my_schemes_copy1/screens/housing_page.dart';
import 'package:my_schemes_copy1/screens/law_page.dart';
import 'package:my_schemes_copy1/screens/science_page.dart';
import 'package:my_schemes_copy1/screens/sports_page.dart';
import 'package:my_schemes_copy1/screens/transport_page.dart';
import 'package:my_schemes_copy1/screens/travel_page.dart';
import 'package:my_schemes_copy1/screens/user_profile_page.dart'; 
import 'package:my_schemes_copy1/screens/ai_agent_page.dart'; // New AI Agent page
import 'package:my_schemes_copy1/screens/business_page.dart'; // Placeholder
//import 'package:my_schemes_copy1/screens/women_page.dart'; // Placeholder

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDUwMJ3nF0V9OssQ6cybbecrF-C79ZqGlE",
      appId: "1:63494319191:android:44dda0e03c4dfdca198712",
      messagingSenderId: "63494319191",
      projectId: "my-scheme-copy1",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Centralized Government Portal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      routes: {
        '/education': (context) =>  EducationPage(),
        '/health': (context) => const HealthPage(),
        '/agriculture': (context) => const AgriculturePage(),
        '/business': (context) => const BusinessPage(), // Placeholder page
        '/housing': (context) => const HousingPage(),
        '/sports': (context) => const SportsPage(),
        '/travel': (context) => const TravelPage(),
        '/transport': (context) => const TransportPage(),
        '/finance': (context) => FinancePage(),
        '/law': (context) =>  LawJusticePage(),
        '/science': (context) => const SciencePage(),
        //'/women': (context) => const WomenPage(), // Placeholder page
        '/profile': (context) => const UserProfilePage(),
        //'/ai': (context) => const AIAgentPage(), // Added AI Agent route
      },
    );
  }
}
