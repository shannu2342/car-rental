# Car Rental App

A modern, user-friendly car rental application built with Flutter, designed to simplify the process of finding and booking rental cars.

## Features

- **Car Listings**: Browse through a wide selection of available cars with detailed information
- **Search & Filters**: Find the perfect car using search functionality and various filters
- **Car Details**: View comprehensive information about each car, including images, specifications, and pricing
- **Booking System**: Easy-to-use booking interface with date selection and confirmation
- **User Profile**: Manage your bookings and personal information
- **Responsive Design**: Works seamlessly on mobile devices
- **Dark/Light Theme**: Support for both dark and light themes based on system preferences

## Screens

1. **Splash Screen**: Initial loading screen
2. **Onboarding Screen**: Welcome and app introduction
3. **Login Screen**: User authentication
4. **Main Screen**: Bottom navigation with two main sections:
   - **Car List Screen**: Browse and search for available cars
   - **Profile Screen**: Manage user profile and bookings
5. **Car Detail Screen**: Detailed information about selected car
6. **Booking Form Screen**: Fill in booking details
7. **Booking Confirmation Screen**: Confirmation of successful booking

## Technology Stack

- **Flutter**: UI framework
- **Dart**: Programming language
- **Provider**: State management
- **Material Design**: UI components and guidelines

## Getting Started

### Prerequisites

- Flutter SDK (version 3.9.2 or higher)
- Dart SDK (version 3.9.2 or higher)
- Android Studio/VS Code with Flutter plugins

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd car_rental_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # Entry point of the application
├── data/
│   └── mock_cars.dart       # Mock data for car listings
├── models/
│   ├── car_model.dart       # Car model
│   ├── booking_model.dart   # Booking model
│   └── filter_model.dart    # Filter model
├── providers/
│   ├── booking_provider.dart # Booking state management
│   └── filter_provider.dart  # Filter state management
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── login_screen.dart
│   ├── main_screen.dart
│   ├── car_list_screen.dart
│   ├── car_detail_screen.dart
│   ├── booking_form_screen.dart
│   ├── booking_confirmation_screen.dart
│   └── profile_screen.dart
└── widgets/
    └── car_card.dart        # Reusable car card widget
```

## Assets

- **Car Images**: Located in `Assets/car3/` directory
- **Car Data**: JSON file at `Assets/car_images.json`

## Usage

1. **Browse Cars**: Launch the app and navigate to the Cars tab to see available cars
2. **Search & Filter**: Use the search bar and filter options to find specific cars
3. **View Details**: Tap on a car card to view detailed information
4. **Book a Car**: On the car detail screen, tap "Book Now" to start the booking process
5. **Manage Bookings**: Navigate to the Profile tab to view and manage your bookings

## Development

### Adding New Cars

1. Add car images to `Assets/car3/` directory
2. Update the mock data in `lib/data/mock_cars.dart`
3. Ensure all required fields are filled in the Car model

### Customizing Themes

The app supports both light and dark themes. To customize:

1. Modify the `theme` and `darkTheme` properties in `lib/main.dart`
2. Adjust colors, fonts, and other theme properties

### Adding New Features

1. Create new screen widgets in `lib/screens/`
2. Add state management in `lib/providers/` if needed
3. Update navigation in `lib/main.dart` and `lib/screens/main_screen.dart`

## License

This project is licensed under the MIT License.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Acknowledgments

- Flutter documentation: https://flutter.dev/docs
- Material Design guidelines: https://material.io/design
