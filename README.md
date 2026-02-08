# A2Z Logistics - Smart Delivery Management System

A comprehensive Flutter-based logistics management platform with separate applications for administrators and delivery drivers.

## 📦 Project Structure

```
A2Z/
├── admin/          # Desktop/Web Admin Dashboard
└── driver/         # Mobile Driver Application
```

## 🎯 Applications

### 1. Admin Application (Desktop/Web)

Comprehensive dashboard for logistics operations management.

#### Features
- **Dashboard Overview** - Real-time statistics and analytics
  - Active jobs, completed jobs, drivers online, total earnings
  - Interactive charts (line, bar, pie charts)
  - Live driver location tracking on Google Maps
  
- **Job Management**
  - Create and manage delivery jobs
  - CSV import for bulk job creation
  - OCR image upload for automated data entry
  - Advanced filtering and search
  
- **Driver Management**
  - Monitor driver performance and status
  - Vehicle information tracking
  - Performance scoring system
  
- **Performance & Reports**
  - Driver performance analytics
  - Job completion rate visualization
  - Custom report generation
  
- **Accounting Module**
  - Weekly/monthly earnings tracking
  - Driver payout management
  - Profit margin analysis
  - Export to Excel/PDF

#### Tech Stack
- Flutter SDK ^3.7.2
- google_fonts ^6.1.0
- fl_chart ^0.68.0 (Data visualization)
- data_table_2 ^2.5.12 (Advanced tables)
- file_picker ^8.0.0+1
- image_picker ^1.0.7
- google_maps_flutter ^2.5.3

### 2. Driver Application (Mobile)

Mobile app for delivery drivers with real-time tracking and proof of delivery.

#### Features
- **Dashboard**
  - Personal statistics (assigned jobs, completed, performance, earnings)
  - Current route with Google Maps integration
  - Active job details with status updates
  
- **My Jobs**
  - View all assigned deliveries
  - Multi-stage status tracking:
    - Job Received → En Route → Loading → In Transit → Unloading → Paperwork → Completed
  - Quick status updates with photo capture
  
- **Proof of Delivery (POD)**
  - Photo capture for loading process
  - Photo capture for unloading process
  - Paperwork documentation upload
  - Delivery confirmation checkbox
  - Validation before submission
  
- **Profile Management**
  - Driver information and ID
  - Vehicle details (type, license plate, vehicle ID)
  - Performance score (92% overall)
  - Detailed metrics (on-time delivery, customer rating, safety score)
  - Job history (daily, weekly, monthly, total)

#### Tech Stack
- Flutter SDK ^3.7.2
- google_fonts ^6.1.0
- google_maps_flutter ^2.5.3
- image_picker ^1.0.7
- geolocator ^10.1.0 (GPS tracking)
- permission_handler ^11.3.0

## 🎨 Design System

- **Color Scheme**: Primary Blue & Yellow
- **UI Style**: Clean, modern Material Design
- **Components**: Reusable widgets (StatsCard, Sidebar, JobTable)
- **Responsive**: Adapts to different screen sizes

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.7.2 or higher
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/Shujah-Abdur-Rafay/A2Z-Logistics.git
cd A2Z-Logistics
```

2. **Setup Admin App**
```bash
cd admin
flutter pub get
flutter run -d chrome  # For web
# or
flutter run -d windows  # For desktop
```

3. **Setup Driver App**
```bash
cd driver
flutter pub get
flutter run  # For mobile device/emulator
```

## 📱 Screenshots

### Admin Dashboard
- Real-time statistics and analytics
- Job management interface
- Driver tracking on maps
- Financial reports

### Driver App
- Mobile-friendly dashboard
- Job list with status tracking
- Proof of delivery capture
- Driver profile and performance

## 🔐 Authentication

Both applications include login screens:
- **Admin App**: Email/Password with role selection (Admin/Operator)
- **Driver App**: Email/Phone and Password

## 🛠️ Development

### Project Structure

**Admin App:**
```
lib/
├── main.dart
├── screens/
│   ├── login_screen.dart
│   └── dashboard_screen.dart
├── widgets/
│   ├── sidebar.dart
│   ├── stats_card.dart
│   └── job_table.dart
└── utils/
    └── app_theme.dart
```

**Driver App:**
```
lib/
├── main.dart
├── screens/
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── my_jobs_screen.dart
│   ├── profile_screen.dart
│   └── proof_of_delivery_screen.dart
├── widgets/
│   └── stats_card.dart
└── utils/
    └── app_theme.dart
```

## 📋 Features Roadmap

- [ ] Backend integration (Firebase/REST API)
- [ ] Real-time notifications
- [ ] Chat between admin and drivers
- [ ] Route optimization
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Offline mode support

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

**Shujah Abdur Rafay**
- GitHub: [@Shujah-Abdur-Rafay](https://github.com/Shujah-Abdur-Rafay)

## 📞 Support

For support, email or open an issue in the GitHub repository.

---

**Built with ❤️ using Flutter**
