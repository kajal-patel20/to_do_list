# To-Do List App 📝

A feature-rich Flutter to-do list application with local database persistence and API integration. This app allows users to manage their daily tasks efficiently with a clean and intuitive interface.

## Features ✨

- **Create Tasks**: Add new to-do items with custom titles
- **Edit Tasks**: Update existing tasks with ease
- **Delete Tasks**: Remove completed or unwanted tasks
- **Mark as Complete**: Toggle task completion status with a checkbox
- **Local Database**: Persistent storage using SQLite (sqflite)
- **API Integration**: Fetch sample todos from DummyJSON API
- **Cross-Platform**: Supports Android, iOS, Web, Windows, macOS, and Linux

## Screenshots 📱

_Add screenshots of your app here to showcase the UI_

## Tech Stack 🛠️

- **Framework**: Flutter SDK ^3.10.1
- **Programming Language**: Dart
- **Database**: SQLite (via sqflite package)
- **HTTP Client**: http package for API calls
- **State Management**: StatefulWidget
- **Architecture**: Modular structure with separate screens and data layers

## Dependencies 📦

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  sqflite: ^2.4.2         
  path: ^1.8.4             
  http: ^1.6.0             

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

## Project Structure 📂

```
lib/
├── main.dart                 # App entry point
├── home_screen.dart          # Main screen with todo list
├── model.dart                # Todo data model
├── tile.dart                 # Todo list item widget
├── api.dart                  # API model definitions
├── data/
│   └── db.dart              # SQLite database helper
└── screens/
    ├── add_screen.dart      # Add/Edit todo screen
    └── list_screen.dart     # Todo list view
```

## Getting Started 🚀

### Prerequisites

- Flutter SDK (3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- An emulator or physical device for testing

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd to_do_list
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
No additional setup required.

#### iOS
```bash
cd ios
pod install
cd ..
```

#### Web
```bash
flutter run -d chrome
```

#### Windows/Linux/macOS
Ensure you have enabled desktop support:
```bash
flutter config --enable-windows-desktop
flutter config --enable-linux-desktop
flutter config --enable-macos-desktop
```

## How to Use 📖

1. **Add a Todo**: 
   - Tap the floating action button (+) on the home screen
   - Enter your todo title in the text field
   - Click "Add Todo" to save

2. **Edit a Todo**:
   - Tap the edit icon (✏️) on any todo item
   - Modify the title
   - Click "Save Todo" to update

3. **Mark as Complete**:
   - Tap the checkbox next to any todo item
   - Completed items will show a strikethrough effect

4. **Delete a Todo**:
   - Tap the delete icon (🗑️) on any todo item
   - The item will be removed from the list

5. **Fetch Sample Todos**:
   - Tap the API button in the app bar
   - Sample todos will be fetched from DummyJSON API and saved to your database

## Database Schema 🗄️

The app uses SQLite with the following table structure:

```sql
CREATE TABLE todos(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  isDone INTEGER NOT NULL
)
```

## API Integration 🌐

The app integrates with the [DummyJSON Todos API](https://dummyjson.com/todos) to fetch sample todo items.

**Endpoint**: `GET https://dummyjson.com/todos`

## Code Highlights 💡

### Database Operations
- **DBHelper**: Singleton pattern for database management
- **CRUD Operations**: Create, Read, Update, Delete todos
- **Asynchronous**: All database operations are async for smooth UI

### State Management
- Uses `StatefulWidget` with `setState()` for reactive UI updates
- Efficient list rendering with `ListView.builder`

## Building for Production 🏗️

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

### Windows
```bash
flutter build windows --release
```

## Troubleshooting 🔧

**Issue**: Database not persisting data
- Solution: Ensure proper async/await usage in database operations

**Issue**: API fetch fails
- Solution: Check internet connection and API endpoint availability

**Issue**: Build errors
- Solution: Run `flutter clean` then `flutter pub get`

## Future Enhancements 🚧

- [ ] Add categories/tags for todos
- [ ] Implement due dates and reminders
- [ ] Add search and filter functionality
- [ ] Theme customization (dark/light mode)
- [ ] Cloud sync with Firebase
- [ ] Priority levels for tasks
- [ ] Statistics and productivity insights

## Contributing 🤝

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License 📄

This project is open source and available under the [MIT License](LICENSE).

## Author ✍️

Kajal Patel

## Acknowledgments 🙏

- [Flutter Documentation](https://docs.flutter.dev/)
- [SQLite Plugin (sqflite)](https://pub.dev/packages/sqflite)
- [DummyJSON API](https://dummyjson.com/)
- Flutter community for inspiration and support

---

**Made with ❤️ using Flutter**
