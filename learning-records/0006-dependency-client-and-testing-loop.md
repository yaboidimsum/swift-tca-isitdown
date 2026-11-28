# Dependencies, @DependencyClient, and Test Assertions

The user established how `@DependencyClient` models interfaces as lightweight structs of closures, how `DependencyKey` provides `liveValue` and `previewValue` (which Xcode automatically selects in SwiftUI `#Preview`), how `DependencyValues` provides KeyPath access (`\.siteCheckClient`), how `store.receive(\.action)` uses CaseKeyPaths to pattern-match effect results, and how the Arrange-Act-Assert (AAA) pattern configures `withDependencies` before dispatching actions.

## Implications
Can now introduce Effect cancellation, debouncing, and managing in-flight task race conditions using TCA's `.cancellable(id:)` and `.cancel(id:)` APIs in Lesson 7.
