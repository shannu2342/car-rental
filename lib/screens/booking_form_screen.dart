import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/booking_model.dart';
import '../models/car_model.dart';
import '../providers/booking_provider.dart';
import '../screens/booking_confirmation_screen.dart';

class BookingFormScreen extends StatefulWidget {
  final Car car;

  const BookingFormScreen({super.key, required this.car});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userNameController = TextEditingController();
  final _pickupLocationController = TextEditingController();
  DateTime? _pickupDate;
  DateTime? _returnDate;

  @override
  void dispose() {
    _userNameController.dispose();
    _pickupLocationController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_pickupDate == null || _returnDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select both pickup and return dates'),
          ),
        );
        return;
      }

      if (_returnDate!.isBefore(_pickupDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Return date must be after pickup date'),
          ),
        );
        return;
      }

      final booking = Booking(
        id: 0,
        car: widget.car,
        userName: _userNameController.text,
        pickupDate: _pickupDate!,
        returnDate: _returnDate!,
        pickupLocation: _pickupLocationController.text,
      );

      Provider.of<BookingProvider>(context, listen: false)
          .addBooking(booking);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BookingConfirmationScreen(booking: booking),
        ),
      );
    }
  }

  Future<void> _selectDate(BuildContext context, bool isPickup) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selectedDate != null) {
      setState(() {
        if (isPickup) {
          _pickupDate = selectedDate;
        } else {
          _returnDate = selectedDate;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Form'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Car information
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.car.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '₹${widget.car.pricePerDay}/day',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.green[600],
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // User name
              TextFormField(
                controller: _userNameController,
                decoration: const InputDecoration(
                  labelText: 'User Name',
                  hintText: 'Enter your full name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Pickup date
              InkWell(
                onTap: () => _selectDate(context, true),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Pickup Date',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: _pickupDate == null
                      ? const Text('Select pickup date')
                      : Text(
                          '${_pickupDate!.day}/${_pickupDate!.month}/${_pickupDate!.year}',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
              const SizedBox(height: 16),

              // Return date
              InkWell(
                onTap: () => _selectDate(context, false),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Return Date',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: _returnDate == null
                      ? const Text('Select return date')
                      : Text(
                          '${_returnDate!.day}/${_returnDate!.month}/${_returnDate!.year}',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
              const SizedBox(height: 16),

              // Pickup location
              TextFormField(
                controller: _pickupLocationController,
                decoration: const InputDecoration(
                  labelText: 'Pickup Location',
                  hintText: 'Enter pickup location',
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter pickup location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Confirm booking button
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Confirm Booking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
