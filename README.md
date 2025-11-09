# DevTools Playground

A Flutter project demonstrating various DevTools features and their practical usage.

## DevTools Overview

This project showcases six essential Flutter DevTools that help developers debug, profile, and optimize their applications:

### 🧱 Flutter Inspector

The Flutter Inspector helps visualize and explore the widget tree of your Flutter application. It allows you to:

- View the widget hierarchy and structure
- Inspect widget properties and state
- Debug layout issues with visual debugging tools
- Toggle debug paint, slow animations, and repaint rainbow
- Identify widget overflow and sizing problems

### 🌐 Network View

The Network View monitors HTTP/HTTPS network requests made by your application. Features include:

- Track all network calls in real-time
- View request and response details (headers, body, status codes)
- Measure network request timing and performance
- Debug API integration issues
- Monitor data transfer sizes

### 🪵 Logging View

The Logging View captures and displays log messages from your application. It provides:

- Real-time log streaming from your app
- Different log levels (info, warning, error, debug)
- Filtering and searching capabilities
- Stack trace viewing for errors
- Custom log message recording

### 🧠 CPU Profiler

The CPU Profiler helps identify performance bottlenecks in your code. You can:

- Record and analyze CPU usage
- Identify expensive function calls
- View flame charts and call trees
- Measure method execution times
- Optimize slow-running code sections

### 💾 Memory View

The Memory View helps track memory usage and detect memory leaks. Features include:

- Monitor memory allocation and usage
- Track heap snapshots over time
- Identify memory leaks and excessive allocations
- Analyze object retention and garbage collection
- View memory allocation timelines

### 🎨 Performance View

The Performance View focuses on rendering performance and frame timing. It helps you:

- Monitor frame rendering performance (60fps/120fps targets)
- Identify UI jank and dropped frames
- Analyze raster and UI thread performance
- View timeline events and their durations
- Optimize smooth animations and transitions

## Getting Started

1. Clone this repository
2. Run `flutter pub get` to install dependencies
3. Launch the app with `flutter run`
4. Open Flutter DevTools to explore each feature in action

## Resources

- [Flutter DevTools Documentation](https://docs.flutter.dev/tools/devtools)
- [Flutter Performance Best Practices](https://docs.flutter.dev/perf/best-practices)
- [Debugging Flutter Apps](https://docs.flutter.dev/testing/debugging)
