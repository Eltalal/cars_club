class CarModel {
  final String name;
  final int year;
  final int price;
  final bool isNew;
  final List<String> images;

  final int hp;
  final String fuelType;
  final int mileage;

  final List<String> features;
  final String description;

  CarModel({
    required this.name,
    required this.year,
    required this.price,
    required this.isNew,
    required this.images,
    required this.hp,
    required this.fuelType,
    required this.mileage,
    required this.features,
    required this.description,
  });
}
