# Flutter Theme Showcase

`Flutter Theme Showcase` is a beginner-friendly Flutter tutorial app that demonstrates how to implement Light Theme, Dark Theme, and System Theme using Flutter `ThemeData` and `ThemeMode`.

The project uses `BLoC/Cubit` for theme state management and follows a lightweight MVVM-style structure so developers can learn theme handling without unnecessary complexity.

## Purpose

The goal of this project is to teach Flutter developers how to:

- define light and dark themes cleanly
- switch themes across the entire app
- keep UI reactive to theme changes
- organize theme-related code in a maintainable structure
- avoid hardcoded colors inside widgets

This project is designed for junior Flutter developers who want a practical example of theme management that is simple enough to follow, but structured well enough to grow.

## Features

- Light Theme support
- Dark Theme support
- System Theme support using device settings
- Theme switching with `Cubit`
- Beginner-friendly MVVM-style structure
- Home screen that showcases themed UI components
- Settings page for switching between theme modes
- Example form screen showing themed inputs, validation, and controls

## Project Structure

This project follows a lightweight MVVM-style approach:

- `View`
  UI pages and widgets such as the Home screen and Settings screen.
- `ViewModel`
  Small presentation helpers for view-specific text or formatting logic.
- `Cubit`
  Manages the current theme mode and notifies the app when it changes.
- `Theme`
  Central place for `ThemeData`, color tokens, and theme extensions.

Example structure:

```text
lib/
  app/
    app.dart
    theme/
      app_theme.dart
      app_color_tokens.dart
      theme_context_extension.dart
  features/
    home/
      view/
      view_model/
    settings/
      view/
    theme/
      bloc/
      model/
    forms/
      view/
```

## How Theme Works in This Project

Flutter provides three main theme modes:

### `ThemeMode.light`

The app always uses the light theme.

### `ThemeMode.dark`

The app always uses the dark theme.

### `ThemeMode.system`

The app follows the device setting automatically. If the device is in dark mode, the app uses the dark theme. If the device is in light mode, the app uses the light theme.

In this project, `MaterialApp` is configured with:

- `theme`
- `darkTheme`
- `themeMode`

The selected `themeMode` comes from a `Cubit`.

### Theme switching flow

1. The user selects a theme option on the Settings page.
2. `ThemeCubit` emits a new `ThemeOption`.
3. `BlocBuilder` rebuilds `MaterialApp`.
4. Flutter applies the correct theme to the whole app.

Small example from the project:

```dart
return BlocProvider(
  create: (_) => ThemeCubit(),
  child: BlocBuilder<ThemeCubit, ThemeOption>(
    builder: (context, themeOption) {
      return MaterialApp(
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: themeOption.themeMode,
        home: const HomePage(),
      );
    },
  ),
);
```

## Design System for Colors

A simple color system makes theme handling easier and cleaner.

This project keeps colors in a centralized theme layer using `AppColorTokens`.

### Core color roles

- `Primary`
  Main brand color used for primary actions and emphasis.
- `Secondary`
  Supporting accent color.
- `Background`
  The main screen background.
- `Surface`
  Used for cards, sheets, inputs, and contained UI sections.
- `Text Primary`
  Main readable text color.
- `Text Secondary`
  Supporting text color for less emphasis.
- `Border / Divider`
  Used to separate content areas softly.

### Light vs Dark example

| Role | Light Theme | Dark Theme |
|---|---|---|
| Primary | Strong brand color | Slightly brighter brand color |
| Background | Very light | Deep dark |
| Surface | White or near-white | Slightly lighter than background |
| Text Primary | Dark text | Light text |
| Text Secondary | Muted dark gray | Muted light gray |
| Border | Soft light border | Soft dark border |

This difference matters because dark mode is not just color inversion. Backgrounds, surfaces, text, and borders need intentional contrast so the UI still feels clear and layered.

## How to Add Colors for Light and Dark Themes

Best practices used in this project:

- define colors in one centralized place
- keep separate light and dark palettes
- map those colors into `ThemeData` and `ColorScheme`
- avoid hardcoding colors inside widgets
- read colors from `Theme.of(context)` or theme extensions

Example palette structure:

```dart
factory AppColorTokens.light() {
  return const AppColorTokens(
    brand: Color(0xFF0F766E),
    background: Color(0xFFF6FBFA),
    surface: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF10201D),
    textSecondary: Color(0xFF516764),
  );
}

factory AppColorTokens.dark() {
  return const AppColorTokens(
    brand: Color(0xFF5EEAD4),
    background: Color(0xFF081412),
    surface: Color(0xFF0F1C1A),
    textPrimary: Color(0xFFE6F4F1),
    textSecondary: Color(0xFF9DB4B0),
  );
}
```

## Defining Light and Dark Themes

The project defines two theme builders:

```dart
static ThemeData light() => _buildTheme(Brightness.light);
static ThemeData dark() => _buildTheme(Brightness.dark);
```

Inside `_buildTheme`, the app:

- picks the correct light or dark color tokens
- creates a `ColorScheme`
- configures typography
- themes components like:
  - `AppBarTheme`
  - `CardTheme`
  - `InputDecorationTheme`
  - `FilledButtonTheme`
  - `ElevatedButtonTheme`
  - `OutlinedButtonTheme`
  - `ListTileTheme`
  - `SwitchTheme`
  - `CheckboxTheme`

This is important because a complete theme is more than just changing a background color.

## Using Cubit to Switch Theme

The project uses a simple `Cubit`:

```dart
class ThemeCubit extends Cubit<ThemeOption> {
  ThemeCubit() : super(ThemeOption.system);

  void changeTheme(ThemeOption themeOption) {
    emit(themeOption);
  }
}
```

This keeps theme state separate from UI code and makes the app easier to test and maintain.

## Using `Theme.of(context)`

Widgets should read colors and text styles from the active theme instead of hardcoding values.

Example:

```dart
final theme = Theme.of(context);

Text(
  'Hello Theme',
  style: theme.textTheme.headlineSmall,
);
```

This project also uses a small extension to access custom color tokens more conveniently:

```dart
final colors = context.colors;
```

That allows widgets to stay clean while still using centralized theme values.

## What the Home Screen Demonstrates

The Home screen intentionally shows multiple UI elements so beginners can compare how Light Theme and Dark Theme affect:

- app bar styling
- scaffold background
- cards and surfaces
- headings, body text, and caption text
- icons
- dividers and borders
- button styles
- input fields
- list tiles
- disabled states

Tooltips are included on key sections to explain what changes and why those changes improve readability and contrast.

## Persistence (Optional)

Right now, the project focuses on theme switching logic and UI structure. If you want the selected theme to stay saved after the app restarts, you can persist the value using `SharedPreferences`.

Typical approach:

1. Save the selected theme mode when the user changes it.
2. Load the saved value when the app starts.
3. Initialize the `ThemeCubit` with that saved theme.

Simple idea:

```dart
final prefs = await SharedPreferences.getInstance();
await prefs.setString('theme_mode', themeOption.name);
```

Then on startup:

```dart
final savedMode = prefs.getString('theme_mode');
```

This is a useful next step once the basic theme architecture is understood.

## Getting Started

### Prerequisites

- Flutter SDK installed
- A device, emulator, or simulator

### Run the project

```bash
flutter pub get
flutter run
```

### Run analysis and tests

```bash
flutter analyze
flutter test
```

## Best Practices

- Keep all theme colors centralized.
- Avoid direct color usage inside widgets whenever possible.
- Use `ThemeData` and `ColorScheme` instead of manually styling every widget.
- Keep the UI reactive by rebuilding from state changes.
- Test both light and dark themes regularly.
- Make sure text contrast remains readable in both modes.
- Differentiate `background` and `surface` colors clearly.
- Keep business logic and UI responsibilities separate.

## Why This Structure Is Useful

This project stays intentionally small, but it demonstrates the core ideas used in real Flutter apps:

- state-driven theme switching
- centralized design tokens
- reusable theme configuration
- clean separation between UI and state logic

That makes it a good starting point for tutorials, learning projects, and small production apps.

## Suggested Improvements

If you want to extend the project further, good next steps are:

- add `SharedPreferences` persistence
- add a dedicated components showcase screen
- add more theme-aware widgets such as dialogs, chips, and bottom sheets
- support custom brand themes
- add unit tests for theme state behavior

## License

This project is for educational purposes. Add a license if you plan to distribute or reuse it publicly.
