import 'car_model.dart';

class Booking {
  final int id;
  final Car car;
  final String userName;
  final DateTime pickupDate;
  final DateTime returnDate;
  final String pickupLocation;

  const Booking({
    required this.id,
    required this.car,
    required this.userName,
    required this.pickupDate,
    required this.returnDate,
    required this.pickupLocation,
  });

  int get totalDays => returnDate.difference(pickupDate).inDays + 1;
  int get totalPrice => totalDays * car.pricePerDay;
}
