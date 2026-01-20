class Car {
  final int id;
  final String name;
  final List<String> images;
  final int pricePerDay;
  final String fuelType;
  final int seats;
  final String transmission;
  final bool isAvailable;

  Car({
    required this.id,
    required this.name,
    required this.images,
    required this.pricePerDay,
    required this.fuelType,
    required this.seats,
    required this.transmission,
    required this.isAvailable,
  });

  // Getter for the main image (first image in the list)
  String get imageUrl => images[0];
}
