# Swipe Discover — iOS App

Tinder-style venue discovery app for Edinburgh Fringe 2026. Built with pure SwiftUI and Swift, targeting iOS 17+.

## Requirements

- Xcode 15+
- iOS 17+ deployment target
- Swift 5.9+

## Project Structure

```
SwipeDiscover/
├── Package.swift
└── Sources/SwipeDiscover/
    ├── SwipeDiscoverApp.swift         # @main entry point + RootView
    ├── Models/
    │   └── Venue.swift                # Venue model + sample data
    ├── ViewModels/
    │   └── AppViewModel.swift         # @Observable app state
    └── Views/
        ├── LandingView.swift          # Onboarding / Sign In
        ├── ContentView.swift          # TabView shell
        ├── DiscoverView.swift         # Card swipe screen
        ├── VenueCardView.swift        # Individual swipeable card
        ├── TripBoardView.swift        # Saved venues grid
        ├── ProfileView.swift          # User profile + preferences
        └── SettingsView.swift         # Settings toggles
```

## Opening in Xcode

1. Clone or download this folder.
2. Open `Package.swift` in Xcode — it will open as a Swift Package.
3. Select an iOS 17 simulator or connected device.
4. Press Run (⌘R).

## Features

- **LandingView** — App icon, title, beta badge, 3 feature rows, Sign in with Apple, email register fallback
- **DiscoverView** — Drag-gesture card stack with LIKE/NOPE overlays, rotation, action buttons (Rewind / Nope / Like)
- **TripBoardView** — Filterable 2-column grid of saved venues with animated removal
- **ProfileView** — Avatar, stats, preference sliders, Settings sheet, Sign Out with confirmation alert
- **SettingsView** — Dark Mode (ColorScheme), Notifications, Privacy toggles

## Design Tokens

| Token | Value |
|-------|-------|
| Accent (Indigo) | `#6366f1` |
| Action (Orange) | `#f97316` |
| Neutral (Slate) | `#94a3b8` |
| iOS Target | 17+ |

## Sample Venues

| Venue | Rating | Price |
|-------|--------|-------|
| The Witchery | 4.0 | £££ |
| Café Royal | 4.3 | ££ |
| The Dome | 4.2 | £££ |
| Dishoom | 4.6 | ££ |
| The Lookout | 4.4 | £££ |
| Timberyard | 4.5 | £££ |
