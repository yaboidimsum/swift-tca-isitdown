# Eliminating Impossible States, Sum Types, and State Discipline

The user established the distinction between multiplication of boolean state flags (state explosion) and sum types (enums), the traffic light analogy for mutual exclusivity, payload data co-location via associated values, compiler-enforced exhaustiveness, and the rule of thumb for when to use `Bool` vs `Enum`.

## Implications
Can now introduce external dependencies safely: extracting network side effects out of reducers into `@DependencyClient` clients and registering them in the TCA dependency system.
