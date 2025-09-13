class Player {
  final String id;
  final String name;
  final String position;
  final int height; // in cm
  final String college;
  final int age;
  final String country;
  final List<String> strengths;
  final double rating;

  const Player({
    required this.id,
    required this.name,
    required this.position,
    required this.height,
    required this.college,
    required this.age,
    required this.country,
    required this.strengths,
    required this.rating,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'height': height,
      'college': college,
      'age': age,
      'country': country,
      'strengths': strengths,
      'rating': rating,
    };
  }

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      name: json['name'],
      position: json['position'],
      height: json['height'],
      college: json['college'],
      age: json['age'],
      country: json['country'],
      strengths: List<String>.from(json['strengths']),
      rating: json['rating'].toDouble(),
    );
  }
}