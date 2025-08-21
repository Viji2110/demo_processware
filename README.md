# Demo Processware - Flutter Application

A comprehensive Flutter application demonstrating a process management system with login authentication, dashboard functionality, and query analytics.

## 🚀 Features

### Authentication System
- **Country Code Selection**: Dynamic country picker with phone codes
- **Mobile Number Validation**: Comprehensive validation for international phone numbers
- **Password Security**: Minimum 6-character requirement with validation
- **BLoC State Management**: Clean architecture with proper state handling

### Dashboard
- **Modern UI Design**: Material Design 3 with responsive layout
- **Navigation System**: Seamless navigation between screens
- **User Interface**: Professional dashboard with key metrics and actions

### Query Analytics
- **Customer Management**: Dropdown selection for different customers
- **User Filtering**: Dynamic user lists based on customer selection
- **Date Picker**: Interactive date selection for analytics
- **Data Table**: Comprehensive query data display with status indicators
- **Responsive Design**: Adapts to different screen sizes

## 🏗️ Architecture

### BLoC Pattern Implementation
- **LoginBloc**: Handles authentication state and validation
- **QueryAnalyticsBloc**: Manages customer and user data flow
- **Event-Driven**: Clean separation of events and states
- **Equatable**: Proper state comparison and optimization

### Screen Structure
```
lib/
├── main.dart                 # App entry point with routing
├── blocs/
│   ├── login_bloc.dart       # Authentication logic
│   └── query_analytics_bloc.dart # Analytics data management
└── screens/
    ├── login_screen.dart     # Login interface
    ├── dashboard_screen.dart # Main dashboard
    └── query_analytics_screen.dart # Analytics interface
```

## 🛠️ Setup Instructions

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Git

### Installation
1. **Clone the repository**
   ```bash
   git clone https://github.com/Viji2110/demo_processware.git
   cd demo_processware
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Dependencies
- `flutter_bloc`: State management
- `equatable`: Value equality
- `http`: Network requests
- `intl`: Internationalization
- `country_picker`: Country selection

## 📱 Screenshots

### Login Screen
- Country code picker with flag icons
- Mobile number input with validation
- Password field with security requirements
- Professional Material Design layout

### Dashboard
- Clean, modern interface
- Navigation to different sections
- Responsive design for all devices

### Query Analytics
- Customer and user dropdowns
- Date selection picker
- Data table with status indicators
- Color-coded priority and status badges

## 🔧 Development

### Branch Structure
- `master`: Production-ready code
- `development`: Active development branch

### Code Quality
- Flutter linting rules applied
- Const constructors for performance
- Proper error handling
- Clean code architecture

## 📄 License

This project is for demonstration purposes.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📞 Support

For support and questions, please open an issue in the GitHub repository.
