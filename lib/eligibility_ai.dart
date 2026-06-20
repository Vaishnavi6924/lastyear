// lib/services/eligibility_ai.dart
import 'package:my_schemes_copy1/model_user_profile.dart';
import 'package:my_schemes_copy1/scheme_model.dart';

//import '../models/user_profile.dart';
//import '../models/scheme_model.dart';

class EligibilityAI {
  static List<SchemeModel> getEligibleSchemes(UserProfile user, List<SchemeModel> allSchemes) {
    List<SchemeModel> eligible = [];

    for (var scheme in allSchemes) {
      // Simplified AI logic (you can expand later)
      if (scheme.eligibility.toLowerCase().contains("student") && user.occupation == "Student") {
        eligible.add(scheme);
      } else if (scheme.eligibility.toLowerCase().contains("minority") && user.category == "Minority") {
        eligible.add(scheme);
      } else if (scheme.eligibility.toLowerCase().contains("sc") && user.category == "SC") {
        eligible.add(scheme);
      } else if (scheme.eligibility.toLowerCase().contains("st") && user.category == "ST") {
        eligible.add(scheme);
      } else if (scheme.eligibility.toLowerCase().contains("obc") && user.category == "OBC") {
        eligible.add(scheme);
      } else if (scheme.eligibility.toLowerCase().contains("6-14") &&
          user.age >= 6 && user.age <= 14) {
        eligible.add(scheme);
      }
    }

    return eligible;
  }
}
