enum PawlexRole { parent, caretaker, admin }

class UserProfile {
  final String name;
  final String email;
  final String phone;
  final PawlexRole role;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    PawlexRole? role,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role.name,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: PawlexRole.values.firstWhere(
        (r) => r.name == map['role'],
        orElse: () => PawlexRole.parent,
      ),
    );
  }
}
