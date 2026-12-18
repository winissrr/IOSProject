# HotelTrip 🏨

**HotelTrip** is a cross-platform hotel discovery and booking application built with Flutter and Dart. The application allows users to explore hotels, search for destinations, filter hotels by price, view hotel details, manage favorites, and switch between light and dark themes.

## Features

### 🏨 Hotel Discovery
- Browse hotels loaded from a cloud REST API.
- Search hotels by name, city, or country.
- Filter hotels by destination.
- Filter hotels by maximum price per night.
- View hotel ratings, locations, images, and prices.

### 📱 Hotel Details
- Open detailed information about selected hotels.
- Navigate between application screens.
- Use Hero animations for smooth transitions.

### ❤️ Favorites
- Add and remove hotels from favorites.
- Manage favorite hotels on a separate screen.
- Synchronize favorite items across screens.
- Save favorites locally using SharedPreferences.
- Restore favorite hotels after restarting the application.

### 🎨 Theme Management
- Switch between Light Mode and Dark Mode.
- Save the selected theme locally.
- Restore the previously selected theme when the application starts.

### 🌐 REST API Integration
- Retrieve hotel information from MockAPI.
- Parse JSON responses into type-safe Dart model objects.
- Handle loading, success, and error states.
- Handle network errors and request timeouts.
- Retry failed requests using the Retry button.

### 📅 Booking
- Access the booking screen.
- View and interact with the booking interface.

## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI development |
| Dart | Application programming language |
| Provider | Global state management |
| ChangeNotifier | State notifications |
| HTTP | REST API communication |
| MockAPI | Cloud API for hotel data |
| SharedPreferences | Local data persistence |
| Material Design | User interface components |

## Project Architecture

The project follows a structured architecture to separate application logic, data models, screens, and reusable UI components.

```text
lib/
├── models/
│   └── hotel.dart
│
├── providers/
│   ├── favorites_provider.dart
│   └── theme_provider.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── hotel_details_screen.dart
│   ├── favorites_screen.dart
│   └── booking_screen.dart
│
├── services/
│   └── hotel_api_service.dart
│
├── widgets/
│   └── hotel_card.dart
│
└── main.dart
```

## API Integration

HotelTrip retrieves hotel information from a cloud-based MockAPI endpoint.

**API Endpoint:**

https://6b24f0e8b0d81f3ce2a09f99.mockapi.io/hotels

The API provides hotel information, including:

- Hotel name
- Location
- City and country
- Image URL
- Rating
- Price per night

The application uses the `Hotel` model to convert JSON responses into Dart objects.

## State Management

The application uses the Provider package with ChangeNotifier for global state management.

- `FavoritesProvider` manages favorite hotels and notifies listening widgets when the favorites list changes.
- `ThemeProvider` manages the selected application theme.
- `context.watch()` listens for state changes.
- `context.read()` accesses providers when performing actions.

## Local Data Persistence

SharedPreferences is used to store application data locally.

The application persists:
- Favorite hotels in JSON format.
- The selected light or dark theme.

Saved preferences are restored when the application is restarted.

## Getting Started

### Prerequisites

Before running the project, make sure you have:

- Flutter SDK installed.
- Dart SDK installed.
- Android Studio or IntelliJ IDEA.
- An emulator or a supported device.

### Installation

1. Clone the repository:

```bash
git clone https://github.com/winissrr/IOSProject.git
```

2. Navigate to the project directory:

```bash
cd IOSProject
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

If dependencies are already downloaded, you can also use:

```bash
flutter run --no-pub
```

## Screenshots

Screenshots of the application are provided below.

### Home Screen
![img.png](img.png)

### Hotel Details
![img_1.png](img_1.png)

### Favorites
![img_2.png](img_2.png)

### Booking
![img_3.png](img_3.png)

### Dark Theme
![img_4.png](img_4.png)

## Project Information

**Project:** HotelTrip  
**Platform:** Cross-platform mobile application  
**Framework:** Flutter  
**Language:** Dart  
**University:** Narxoz University  
**Course:** Cross-Platform Mobile Application Development

## Author

Developed as an academic project for the Cross-Platform Mobile Application Development course.

## License

This project was created for educational purposes.
