class FilterModel {
  final double priceRange;
  final String? transmissionType;
  final int? seats;
  final bool showAvailableOnly;

  FilterModel({
    this.priceRange = 5000,
    this.transmissionType,
    this.seats,
    this.showAvailableOnly = false,
  });

  FilterModel copyWith({
    double? priceRange,
    String? transmissionType,
    int? seats,
    bool? showAvailableOnly,
  }) {
    return FilterModel(
      priceRange: priceRange ?? this.priceRange,
      transmissionType: transmissionType ?? this.transmissionType,
      seats: seats ?? this.seats,
      showAvailableOnly: showAvailableOnly ?? this.showAvailableOnly,
    );
  }

  bool isFilterApplied() {
    return transmissionType != null || seats != null || showAvailableOnly || priceRange < 5000;
  }

  FilterModel clear() {
    return FilterModel(
      priceRange: 5000,
      transmissionType: null,
      seats: null,
      showAvailableOnly: false,
    );
  }
}
