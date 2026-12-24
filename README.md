# 🐾 DoggyAires

*Happy dogs. Peaceful owners.*

An iOS app for my own dog boarding business in Buenos Aires, built with SwiftUI. It connects dog owners with me: owners book a stay and follow how their dog is doing, and I manage requests and day-to-day organisation.

**Status: work in progress.** The app is at the mockup stage, and I am currently building the interface for dog owners.

## Screenshots

<p>
  <img src="docs/screenshots/welcome.png" alt="Welcome screen" width="270">
  <img src="docs/screenshots/sign-in.png" alt="Sign-in screen" width="270">
</p>

## Planned features

**For dog owners**

- Fill in a profile for their dog
- Choose boarding dates
- See the total price of the stay
- Follow the dog during the stay through photos, videos and updates

**For the sitter**

- Manage booking requests and organisation

## Current state

- [x] Welcome screen
- [x] Sign-in screen with client-side email and password validation
- [ ] Sign-up screen (placeholder)
- [ ] Authentication backend
- [ ] "Start" and "Forgot password?" actions
- [ ] My dogs screen (static prototype, not yet connected to navigation)
- [ ] Tab bar: Inicio, Mis perros, Estadías, Perfil

## Requirements

- Xcode 13.4 or later
- iOS 15.5 or later

## Getting started

1. Clone the repository.
2. Open `DoggyAires.xcodeproj`.
3. Select the **DoggyAires (iOS)** scheme and a simulator.
4. Press `⌘R`.

To run on a physical device, choose your own team under *Signing & Capabilities*.

## Project structure

```
DoggyAires/
├── DoggyAires.xcodeproj
├── docs/               # Screenshots
├── Shared/
│   ├── App/            # Entry point and root view
│   ├── Views/          # Screens
│   └── Assets.xcassets
├── macOS/              # macOS entitlements
├── Tests iOS/
└── Tests macOS/
```
