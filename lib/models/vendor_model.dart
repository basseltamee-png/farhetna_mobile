enum ServiceCategory {
  makeup,
  hair,
  venues,
  hauteCouture,
}

class VendorModel {
  final int id;
  final String name;
  final ServiceCategory category;
  final String description;
  final String phone;
  final String email;
  final String location;

  const VendorModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.phone,
    required this.email,
    required this.location,
  });
}