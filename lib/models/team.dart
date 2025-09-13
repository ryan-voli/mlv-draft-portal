class Team {
  final String id;
  final String name;
  final String city;
  final String logo;
  final String primaryColor;
  final String secondaryColor;
  final List<String> draftedPlayerIds;
  final int draftPosition;

  const Team({
    required this.id,
    required this.name,
    required this.city,
    required this.logo,
    required this.primaryColor,
    required this.secondaryColor,
    required this.draftedPlayerIds,
    required this.draftPosition,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'logo': logo,
      'primaryColor': primaryColor,
      'secondaryColor': secondaryColor,
      'draftedPlayerIds': draftedPlayerIds,
      'draftPosition': draftPosition,
    };
  }

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'],
      name: json['name'],
      city: json['city'],
      logo: json['logo'],
      primaryColor: json['primaryColor'],
      secondaryColor: json['secondaryColor'],
      draftedPlayerIds: List<String>.from(json['draftedPlayerIds']),
      draftPosition: json['draftPosition'],
    );
  }
}