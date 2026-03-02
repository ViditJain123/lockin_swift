# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Run

This is a native iOS SwiftUI app built with Xcode. There is no CLI build pipeline — use Xcode or `xcodebuild` commands.

```bash
# Build
xcodebuild -project lockinclub.xcodeproj -scheme lockinclub -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build

# Run tests
xcodebuild -project lockinclub.xcodeproj -scheme lockinclub -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17 Pro' test

# Run a specific test
xcodebuild -project lockinclub.xcodeproj -scheme lockinclub -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17 Pro' -only-testing:lockinclubTests/lockinclubTests test
```

## Architecture

- **SwiftUI app** targeting iOS 26.2, Swift 5.0
- **Entry point:** `lockinclub/App/lockinclubApp.swift` — configures Superwall SDK in `init()`, creates `OnboardingStore`, launches `ContentView`
- **Dependencies managed via Swift Package Manager** (no CocoaPods/Carthage)
- **SuperwallKit** (v4.14.0+) handles paywall display and monetization using placement-based triggers (e.g., `"campaign_trigger"`)
- Bundle identifier: `com.lockin.club`
- Uses `PBXFileSystemSynchronizedRootGroup` (Xcode 16+) — file/folder changes inside `lockinclub/` are auto-synced, no pbxproj edits needed for moves
- `Info.plist` lives at the project root (outside the sync group) to avoid Copy Bundle Resources conflicts

## Folder Structure

```
lockinclub/
├── App/                         # Entry point + root navigation
│   ├── lockinclubApp.swift      # @main, Superwall config, store injection
│   └── ContentView.swift        # NavigationStack + destination routing
├── Core/
│   ├── Theme/
│   │   └── AppFont.swift        # Quicksand font helpers
│   ├── Store/
│   │   └── OnboardingStore.swift # @Observable state store
│   └── Navigation/
│       └── OnboardingDestination.swift # Navigation enum
├── Features/
│   ├── Onboarding/
│   │   ├── OnboardingView.swift  # Welcome screen
│   │   └── NameQuestionView.swift # Name input quiz screen
│   └── Paywall/
│       └── PaywallView.swift     # Superwall paywall trigger
├── Components/                   # Shared reusable UI
│   ├── Button3D.swift
│   ├── QuizProgressBar.swift
│   ├── QuizInput.swift
│   └── CloudBackground.swift
└── Resources/
    ├── Fonts/                    # Quicksand .ttf files
    └── Assets.xcassets/
```

## State Management

- Use `@Observable` classes for stores (like Zustand in RN)
- Inject stores via `.environment()` from the app root
- Access in views with `@Environment(StoreName.self)`
- Use `@Bindable var store = store` inside `body` when you need two-way bindings
- Navigation uses `NavigationPath` on the store, driven by enum-based `OnboardingDestination`

## Fonts

- **Quicksand** (Google Fonts) is the app-wide font family, using a single variable font file (`Quicksand-VariableFont_wght.ttf`)
- Use `AppFont.weight(size)` helpers: `.light()`, `.regular()`, `.medium()`, `.semiBold()`, `.bold()`
- Never use `.system()` fonts — always use `AppFont`
- Font file registered in root `Info.plist` under `UIAppFonts`
- After downloading font files, always verify with `file *.ttf` — must show "TrueType Font data", not "HTML document"

## Navigation

- Enum-based routing via `OnboardingDestination` (`.nameQuestion`, `.paywall`)
- `NavigationStack(path:)` bound to `OnboardingStore.navigationPath`
- `navigationDestination(for:)` in `ContentView` handles all routing
- Flow: OnboardingView → NameQuestionView → PaywallView

## Component Conventions

- Reusable components go in `Components/`
- Feature-specific views go in `Features/<FeatureName>/`
- Components accept data via parameters, not environment (keep them pure)
- Stores are `@Observable` classes in `Core/Store/`

## SwiftUI Layout Patterns

- **Full-screen background images:** Always use `.background { Image(...) }` modifier, never place images as ZStack children alongside content. `.fill` aspect ratio makes images larger than the screen, inflating the ZStack and pushing content off-screen.
- **Decorative layers** (overlays, gradients, aurora effects) should also use `.background {}` so they don't participate in layout sizing.
- When converting React Native screens, don't use RN pixel values directly — RN uses density-independent pixels and a different layout system (Flexbox) than SwiftUI.

## Testing

- **Unit tests** (`lockinclubTests/`): Uses Swift Testing framework (`@testable import lockinclub`)
- **UI tests** (`lockinclubUITests/`): Uses XCTest with `XCUIApplication` and launch performance metrics
