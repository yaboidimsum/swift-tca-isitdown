# Mission: Build IsItDown with Modern Swift and TCA

## Why
Master modern Swift and The Composable Architecture from scratch by building a production-grade site availability checker app (`IsItDown`). This builds the mental models needed to build and maintain large-scale Swift codebases.

## Success looks like
- Build and run an iOS or macOS site availability checker app using TCA 1.15+ and Swift 6.
- Model UI states cleanly using Swift value types (`struct`, `enum`) without invalid states.
- Execute network requests, manage dependencies, and handle errors predictably using TCA effects.
- Compose multiple features with tree-based and stack-based navigation.
- Write deterministic unit tests using `TestStore` and Swift Testing.
- Organize code into modular Swift Package Manager (SPM) targets suitable for large codebases.

## Constraints
- Starts with zero prior knowledge of modern Swift and TCA.
- Lessons must avoid cognitive overload: one concept at a time with hands-on code.

## Out of scope
- Legacy TCA patterns (`ViewStore`, `AnyReducer`, `WithViewStore`).
- UIKit or legacy Storyboards.
- Pre-Swift 5.5 concurrency (`DispatchQueue`, completion handlers).
