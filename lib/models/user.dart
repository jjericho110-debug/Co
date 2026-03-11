class User {
  final int? id;
  final String username;
  final String passwordHash;
  final int level;
  final int stabilityPoints;

  User({
    this.id,
    required this.username,
    required this.passwordHash,
    required this.level,
    required this.stabilityPoints,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'passwordHash': passwordHash,
      'level': level,
      'stabilityPoints': stabilityPoints,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int?,
      username: map['username'] as String,
      passwordHash: map['passwordHash'] as String,
      level: map['level'] as int,
      stabilityPoints: map['stabilityPoints'] as int,
    );
  }

  User copyWith({
    int? id,
    String? username,
    String? passwordHash,
    int? level,
    int? stabilityPoints,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
      level: level ?? this.level,
      stabilityPoints: stabilityPoints ?? this.stabilityPoints,
    );
  }
}
