# CHAI Mock Flutter App

A Flutter mockup app for testing the Simula Ad SDK, styled to look like the CHAI app with a content feed.

## Features

- **Content Feed**: Grid layout with content cards
- **Ad Integration**: Ads inserted automatically in the feed using Simula SDK
- **Dark Theme**: Matches CHAI app styling
- **Bottom Navigation**: Standard mobile navigation bar

## Setup

1. **Install dependencies**:
   ```bash
   cd sandbox/chai-mock-flutter
   flutter pub get
   ```

2. **Configure API Key**:
   - Copy `.env.example` to `.env`:
     ```bash
     cp .env.example .env
     ```
   - Open `.env` and set your `SIMULA_API_KEY`:
     ```
     SIMULA_API_KEY=your_api_key_here
     ```
   - **Note**: The API key is required. The app will throw an error if it's missing.

3. **Run the app**:
   ```bash
   flutter run
   ```

## How Ads Work

Ads are automatically inserted into the feed:
- Every 3rd position in the grid shows an ad
- Ads use the conversation context from the feed
- Ads are styled to match the dark theme

## Project Structure

```
lib/
├── main.dart              # App entry point with SimulaProvider
├── screens/
│   └── feed_screen.dart   # Main feed screen with grid layout
├── widgets/
│   ├── content_card.dart  # Content card widget
│   └── ad_card.dart       # Ad card wrapper for NativeAdSlot
├── data/
│   └── content_items.dart # Sample content data
└── models/
    └── message.dart       # Message model re-export
```

## Customization

### Change Ad Frequency

Edit `feed_screen.dart` and modify the `_shouldShowAd` method:

```dart
bool _shouldShowAd(int index) {
  // Change the modulo to adjust frequency
  return index > 0 && (index + 1) % 3 == 0; // Every 3rd item
}
```

### Customize Ad Theme

Edit the `AdCard` widget or pass a custom theme:

```dart
AdCard(
  messages: _conversationContext,
  theme: InChatTheme(
    mode: ThemeMode.dark,
    accent: AccentOption.blue,
    width: double.infinity,
    cornerRadius: 12,
  ),
)
```

## Notes

- The app uses placeholder images from Unsplash
- Content items are defined in `lib/data/content_items.dart`
- Ads are wrapped in `SimulaProvider` at the app level for easy integration
