import '../models/car_model.dart';

final List<Car> mockCars = [
  Car(
    id: 1,
    name: 'Toyota Camry 2024',
    images: [
      'https://images.unsplash.com/photo-1621007947382-bb3c3994e3fb?ixlib=rb-4.0.3&auto=format&fit=crop&w=2000&q=80',
    ],
    pricePerDay: 1800,
    fuelType: 'Petrol',
    seats: 5,
    transmission: 'Automatic',
    isAvailable: true,
  ),
  Car(
    id: 2,
    name: 'Audi A6 2023',
    images: [
      'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?ixlib=rb-4.0.3&auto=format&fit=crop&w=2000&q=80',
    ],
    pricePerDay: 1500,
    fuelType: 'Petrol',
    seats: 5,
    transmission: 'Manual',
    isAvailable: true,
  ),
  Car(
    id: 3,
    name: 'Ford Mustang GT 2023',
    images: [
      'Assets/car3/20220915101616_MUST1.jpg',
      'Assets/car3/20220915101630_MUST5.jpg',
    ],
    pricePerDay: 4200,
    fuelType: 'Petrol',
    seats: 4,
    transmission: 'Automatic',
    isAvailable: true,
  ),
];
