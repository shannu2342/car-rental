import 'package:flutter/material.dart';
import '../models/filter_model.dart';
import '../models/car_model.dart';

class FilterProvider with ChangeNotifier {
  FilterModel _filters = FilterModel();

  FilterModel get filters => _filters;

  void updateFilters(FilterModel newFilters) {
    _filters = newFilters;
    notifyListeners();
  }

  void clearFilters() {
    _filters = FilterModel();
    notifyListeners();
  }

  List<Car> filterCars(List<Car> cars) {
    return cars.where((car) {
      // Price filter
      if (car.pricePerDay > _filters.priceRange) {
        return false;
      }

      // Transmission filter
      if (_filters.transmissionType != null &&
          car.transmission != _filters.transmissionType) {
        return false;
      }

      // Seats filter
      if (_filters.seats != null && car.seats != _filters.seats) {
        return false;
      }

      // Availability filter
      if (_filters.showAvailableOnly && !car.isAvailable) {
        return false;
      }

      return true;
    }).toList();
  }
}
