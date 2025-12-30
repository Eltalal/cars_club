class PartModel {
  final String name;
  final int price;
  final List<String> images;

  final String fuelType;

  final List<String> features;
  final String description;

  PartModel({
    required this.name,
    required this.price,
    required this.images,
    required this.fuelType,
    required this.features,
    required this.description,
  });
}