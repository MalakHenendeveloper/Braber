class BarberModel {
  String? id;
  String? name;
  String? imageUrl;
  String? phone;
  double? rating;
  int? experienceYears;
  bool? isAvailable;
  List<String>? specialties;

  BarberModel({
    this.id,
    this.name,
    this.imageUrl,
    this.phone,
    this.rating,
    this.experienceYears,
    this.isAvailable,
    this.specialties,
  });


  factory BarberModel.fromJson(Map<String, dynamic> json) {
    return BarberModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      phone: json['phone'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      experienceYears: json['experienceYears'],
      isAvailable: json['isAvailable'] ?? true,
      specialties: json['specialties'] != null
          ? List<String>.from(json['specialties'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'phone': phone,
      'rating': rating,
      'experienceYears': experienceYears,
      'isAvailable': isAvailable,
      'specialties': specialties,
    };
  }
}
