class Parent {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final List<String> childrenIds;
  final String profileImageUrl;
  final DateTime createdAt;

  Parent({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.childrenIds,
    this.profileImageUrl = '',
    required this.createdAt,
  });

  factory Parent.empty() {
    return Parent(
      id: '',
      name: '',
      email: '',
      phone: '',
      password: '',
      childrenIds: [],
      createdAt: DateTime.now(),
    );
  }

  bool get isLoggedIn => id.isNotEmpty;
}

class Child {
  final String id;
  final String name;
  final int grade;
  final String classroom;
  final String schoolId;
  final String profileImageUrl;

  Child({
    required this.id,
    required this.name,
    required this.grade,
    required this.classroom,
    required this.schoolId,
    this.profileImageUrl = '',
  });
}
