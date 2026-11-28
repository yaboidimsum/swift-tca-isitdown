# Actions, Pure Reducers, inout Mutation, and Project Structure

The user established how actions represent explicit events, how pure reducers mutate state in-place using `inout` without side effects, why effects are returned separately rather than executed inline, and how domain models live independently from screen features in project folder organization.

## Implications
Can now introduce modern TCA framework macros (`@Reducer`, `@ObservableState`, `Effect.none`, `Effect.run`) and compose state directly in a real feature structure.
