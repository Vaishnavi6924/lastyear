class UserProfile {
  final String name;
  final int age;
  final String occupation;
  final String category; // SC, ST, OBC, Minority, etc.
  final double income;

  UserProfile({
    required this.name,
    required this.age,
    required this.occupation,
    required this.category,
    required this.income,
  });
}
