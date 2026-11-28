# @Reducer Macro, @ObservableState, and Asynchronous Effects

The user established how `@Reducer` structures modern TCA features, how `@ObservableState` tracks property changes for SwiftUI performance, why synchronous state mutations return `Effect.none`, and how asynchronous background operations run inside `Effect.run` while communicating back via `await send(...)`.

## Implications
Can now connect the completed reducer to a concrete SwiftUI view using `StoreOf` and `@Bindable`.
