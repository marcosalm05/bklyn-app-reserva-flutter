class Branch {
  final String id;
  final String name;
  final String image;
  final String address;
  final String phone;
  final String hours;
  final List<String> specialties;
  final List<String> foodImages;
  final List<String> drinkImages;
  final String menuPdfUrl;

  Branch({
    required this.id,
    required this.name,
    required this.image,
    required this.address,
    required this.phone,
    required this.hours,
    required this.specialties,
    required this.foodImages,
    required this.drinkImages,
    required this.menuPdfUrl,
  });
  factory Branch.fromJson(Map<String, dynamic> json ){

    return Branch(
      id: json['id'] ?? '', 
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      hours: json['hours'] ?? '',
      specialties: List<String>.from(json['specialties'] ?? []),
      foodImages: List<String>.from(json['foodImages'] ?? []),
      drinkImages: List<String>.from(json['drinkImages'] ?? []),
      menuPdfUrl: json['menuPdfUrl'] ?? '',
    );

  }
}