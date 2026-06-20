import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Import existing screens
import 'package:my_schemes_copy1/screens/splash_page.dart';
import 'package:my_schemes_copy1/screens/login_page.dart';
import 'package:my_schemes_copy1/screens/signup_page.dart';
import 'package:my_schemes_copy1/screens/home_page.dart';
import 'package:my_schemes_copy1/screens/user_profile_page.dart';
//import 'package:my_schemes_copy1/screens/chatbot_page.dart';
import 'package:my_schemes_copy1/screens/ai_agent_page.dart';
import 'package:my_schemes_copy1/screens/education_page.dart';
import 'package:my_schemes_copy1/screens/health_page.dart';
import 'package:my_schemes_copy1/screens/agriculture_page.dart';
import 'package:my_schemes_copy1/screens/business_page.dart';
import 'package:my_schemes_copy1/screens/housing_page.dart';
import 'package:my_schemes_copy1/screens/sports_page.dart';
import 'package:my_schemes_copy1/screens/travel_page.dart';
import 'package:my_schemes_copy1/screens/transport_page.dart';
import 'package:my_schemes_copy1/screens/finance_page.dart';
import 'package:my_schemes_copy1/screens/law_page.dart';
import 'package:my_schemes_copy1/screens/science_page.dart';
import 'package:my_schemes_copy1/screens/women_child_page.dart';

// Import new Drawer-linked feature pages
import 'package:my_schemes_copy1/screens/eligibility_page.dart';
//import 'package:my_schemes_copy1/screens/bookmarks_page.dart';
import 'package:my_schemes_copy1/screens/news_page.dart';
import 'package:my_schemes_copy1/screens/about_page.dart';
import 'package:my_schemes_copy1/screens/settings_page.dart';
import 'package:my_schemes_copy1/screens/language_page.dart';
import 'package:my_schemes_copy1/screens/feedback_page.dart';
import 'package:my_schemes_copy1/screens/help_page.dart';
import 'package:my_schemes_copy1/widgets/ai_chat_widget.dart ';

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
      initialRoute: '/splashscreen',
      routes: {
        '/splashscreen': (context) => SplashPage(),
        '/login': (context) => LoginPage(),
        '/signup': (context) => SignupPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const UserProfilePage(),
        // '/chatbot': (context) => const ChatBotPage(),
        '/chatbot': (context) => const ChatPage(),
        '/ai': (context) => const AIAgentPage(),

        // Scheme domain routes
        '/education': (context) => EducationPage(),
        '/health': (context) => const HealthPage(),
        '/agriculture': (context) => const AgriculturePage(),
        '/business': (context) => const BusinessPage(),
        '/housing': (context) => const HousingPage(),
        '/sports': (context) => const SportsPage(),
        '/travel': (context) => const TravelPage(),
        '/transport': (context) => const TransportPage(),
        '/finance': (context) => const FinancePage(),
        '/law': (context) => const LawJusticePage(),
        '/science': (context) => const SciencePage(),
        '/women': (context) => const WomenChildPage(),

        // Drawer-feature pages
        '/eligibility': (context) => const EligibilityPage(),
        //'/bookmarks': (context) => const BookmarksPage(),
        '/news': (context) => const NewsPage(),
        '/about': (context) => const AboutUsPage(),
        '/settings': (context) => const SettingsPage(),
        '/language': (context) => const LanguagePage(),
        '/feedback': (context) => const FeedbackPage(),
        '/help': (context) => const HelpPage(),
      },
    );
  }
}
