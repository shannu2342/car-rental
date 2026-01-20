import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_cars.dart';
import '../models/car_model.dart';
import '../models/filter_model.dart';
import '../providers/filter_provider.dart';
import '../screens/car_detail_screen.dart';
import '../widgets/car_card.dart';

class CarListScreen extends StatefulWidget {
  const CarListScreen({super.key});

  @override
  State<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  String _searchQuery = '';

  List<Car> get _filteredCars {
    // Get filtered cars from filter provider
    final filterProvider = Provider.of<FilterProvider>(context, listen: true);
    var filteredCars = filterProvider.filterCars(mockCars);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filteredCars = filteredCars.where((car) => 
        car.name.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    return filteredCars;
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<FilterProvider>(context, listen: true);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Cars'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: _showFilterBottomSheet,
            tooltip: 'Filter',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Search cars',
                hintText: 'Search by car name',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // Filter indicator
          if (filterProvider.filters.isFilterApplied())
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filters applied',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        filterProvider.clearFilters();
                      },
                      child: const Text('Clear all'),
                    ),
                  ],
                ),
              ),
            ),

          // Car list
          Expanded(
            child: _filteredCars.isEmpty
                ? Center(
                    child: Text(
                      _searchQuery.isNotEmpty
                          ? 'No cars found matching "$_searchQuery"'
                          : 'No cars found matching the selected filters',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredCars.length,
                    itemBuilder: (context, index) {
                      final car = _filteredCars[index];
                      return CarCard(
                        car: car,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CarDetailScreen(car: car),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late FilterModel _filters;
  double _priceRange = 5000;
  String? _selectedTransmission;
  int? _selectedSeats;
  bool _showAvailableOnly = false;

  @override
  void initState() {
    super.initState();
    final filterProvider = Provider.of<FilterProvider>(context, listen: false);
    _filters = filterProvider.filters;
    _priceRange = _filters.priceRange;
    _selectedTransmission = _filters.transmissionType;
    _selectedSeats = _filters.seats;
    _showAvailableOnly = _filters.showAvailableOnly;
  }

  void _applyFilters() {
    final filterProvider = Provider.of<FilterProvider>(context, listen: false);
    final newFilters = FilterModel(
      priceRange: _priceRange,
      transmissionType: _selectedTransmission,
      seats: _selectedSeats,
      showAvailableOnly: _showAvailableOnly,
    );
    filterProvider.updateFilters(newFilters);
    Navigator.of(context).pop();
  }

  void _clearFilters() {
    setState(() {
      _priceRange = 5000;
      _selectedTransmission = null;
      _selectedSeats = null;
      _showAvailableOnly = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: MediaQuery.of(context).size.height * 0.85,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header with close button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Filters',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Price Range
            Text(
              'Price Range: ₹${_priceRange.round()}/day',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Slider(
              min: 1000,
              max: 5000,
              divisions: 40,
              value: _priceRange,
              onChanged: (value) {
                setState(() {
                  _priceRange = value;
                });
              },
              activeColor: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),

            // Transmission Type
            Text(
              'Transmission Type',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Text('Manual'),
                    selected: _selectedTransmission == 'Manual',
                    onSelected: (selected) {
                      setState(() {
                        _selectedTransmission = selected ? 'Manual' : null;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: const Text('Automatic'),
                    selected: _selectedTransmission == 'Automatic',
                    onSelected: (selected) {
                      setState(() {
                        _selectedTransmission = selected ? 'Automatic' : null;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Seats
            Text(
              'Seats',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Text('4'),
                    selected: _selectedSeats == 4,
                    onSelected: (selected) {
                      setState(() {
                        _selectedSeats = selected ? 4 : null;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: const Text('5'),
                    selected: _selectedSeats == 5,
                    onSelected: (selected) {
                      setState(() {
                        _selectedSeats = selected ? 5 : null;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: const Text('7'),
                    selected: _selectedSeats == 7,
                    onSelected: (selected) {
                      setState(() {
                        _selectedSeats = selected ? 7 : null;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Availability
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Show available only',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Switch(
                  value: _showAvailableOnly,
                  onChanged: (value) {
                    setState(() {
                      _showAvailableOnly = value;
                    });
                  },
                  activeColor: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearFilters,
                    child: const Text('Clear Filters'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    child: const Text('Apply Filters'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
