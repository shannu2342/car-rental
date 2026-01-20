import 'package:flutter/material.dart';
import '../models/booking_model.dart';

class BookingProvider with ChangeNotifier {
  List<Booking> _bookings = [];
  int _nextId = 1;

  List<Booking> get bookings => _bookings;

  void addBooking(Booking booking) {
    booking = Booking(
      id: _nextId++,
      car: booking.car,
      userName: booking.userName,
      pickupDate: booking.pickupDate,
      returnDate: booking.returnDate,
      pickupLocation: booking.pickupLocation,
    );
    _bookings.add(booking);
    notifyListeners();
  }

  Booking? getCurrentBooking() {
    return _bookings.isNotEmpty ? _bookings.last : null;
  }
}
