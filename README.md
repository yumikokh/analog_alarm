# Analog Alarm

An analog clock app with alarm functionality built with Flutter.

## Features

- Beautiful analog clock display
- Multiple alarm settings
- Customizable alarm sounds
- Cross-platform support (iOS & Android)

## Getting Started

### Prerequisites

- Flutter SDK (3.32.5 or later)
- Dart SDK
- iOS/Android development environment

### Installation

```bash
# Clone the repository
git clone https://github.com/yumikokh/analog_alarm.git

# Navigate to project directory
cd analog_alarm

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Development

### Running Tests

```bash
flutter test
```

### Building for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## CI/CD

This project uses GitHub Actions for continuous integration and Claude Code Action for automated code reviews and issue handling.

### Required Secrets

- `ANTHROPIC_API_KEY`: API key for Claude Code Action

## Contributing

Pull requests are welcome! The project uses Claude Code Action for automated PR reviews.

## License

MIT License
