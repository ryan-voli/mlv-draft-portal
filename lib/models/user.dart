enum UserType {
  league,
  team,
  admin,
}

class User {
  final String id;
  final String username;
  final String name;
  final UserType userType;
  final String? teamId;
  final String? teamName;

  const User({
    required this.id,
    required this.username,
    required this.name,
    required this.userType,
    this.teamId,
    this.teamName,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'name': name,
      'userType': userType.name,
      'teamId': teamId,
      'teamName': teamName,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      name: json['name'],
      userType: UserType.values.firstWhere((e) => e.name == json['userType']),
      teamId: json['teamId'],
      teamName: json['teamName'],
    );
  }
}