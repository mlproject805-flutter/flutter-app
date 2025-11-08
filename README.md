# Supplementary Task - Flutter Message List App

A Flutter application that displays a dynamic list of messages loaded from a JSON file. The app features a modern Material Design 3 interface with interactive message cards.

## 📱 Features

- **Dynamic Message List**: Loads messages from JSON file (`assets/messages.json`)
- **Interactive UI**: Tap any message to see a SnackBar notification
- **Material Design 3**: Modern UI with green color scheme
- **Error Handling**: Graceful handling of loading states and errors
- **Responsive Layout**: Beautiful list view with avatars, timestamps, and message previews

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Git

### Installation

1. Clone the repository:
```bash
git clone https://github.com/YOUR_USERNAME/supplementary-task-flutter-app.git
cd supplementary-task-flutter-app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📁 Project Structure

```
lib/
  └── main.dart          # Main application code
assets/
  └── messages.json      # Message data source
test/
  └── widget_test.dart   # Widget tests
```

## 🎨 App Screenshots

The app displays messages in a card-based list view with:
- Circle avatars showing sender initials
- Sender names in bold
- Message previews (truncated to 2 lines)
- Timestamps on the right side
- Tap interaction with SnackBar feedback

## 📝 Message Data Format

Messages are stored in `assets/messages.json` with the following structure:

```json
{
  "senderName": "John Smith",
  "messagePreview": "Message text here...",
  "timestamp": "10:30 AM"
}
```

## 🔧 Technologies Used

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **Material Design 3**: UI design system
- **JSON**: Data storage format

## 📚 Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is open source and available for educational purposes.

## 👨‍💻 Author

ICT 107 Workshop 7 - Supplementary Task

---

For detailed GitHub workflow and repository management strategies, see [GITHUB_STRATEGY.md](GITHUB_STRATEGY.md)
