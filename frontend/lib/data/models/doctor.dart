class Doctor {
  final String id;
  final String name;
  final String specialization;
  final String qualification;
  final int experience;
  final int fee;
  final double rating;
  final String image;
  final List<String> availableSlots;
  final String about;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.qualification,
    required this.experience,
    required this.fee,
    required this.rating,
    required this.image,
    required this.availableSlots,
    required this.about,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['_id'] as String,
      name: json['name'] as String,
      specialization: json['specialization'] as String,
      qualification: json['qualification'] as String,
      experience: json['experience'] as int,
      fee: json['fee'] as int,
      rating: (json['rating'] as num).toDouble(),
      image: json['image'] as String,
      availableSlots: List<String>.from(json['availableSlots'] ?? []),
      about: json['about'] as String? ?? '',
    );
  }
}
