class User {
  const User({
    required this.id,
    required this.phoneNumber,
    this.name,
    this.hasMpin = false,
  });

  final String id;
  final String phoneNumber;
  final String? name;
  final bool hasMpin;
}

