class School {
  final String id;
  final String name;
  final String address;
  final String city;
  final String state;
  final String phone;
  final String email;
  final String logoUrl;

  School({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.state,
    required this.phone,
    required this.email,
    this.logoUrl = '',
  });
}

class Teacher {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String subject;
  final String profileImageUrl;

  Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.subject,
    this.profileImageUrl = '',
  });
}
