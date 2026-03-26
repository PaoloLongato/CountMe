# Engineering Requirements

## Dependencies
- Internal: [Other modules/teams. Examples: shared UI components, analytics taxonomy, data migration support.]
- External: [Third-party systems or policies. Examples: API provider, App Store rules, payment processor.]

## Data & API
- Data model: [Entities/fields and relationships. Examples: Counter{id, value, updatedAt}, User{id}.]
- Persistence: [Storage strategy. Examples: Core Data, local JSON, CloudKit sync.]
- External services: [APIs and contracts. Examples: POST /counters, rate limits, auth scheme.]
- Other:

## Instrumentation
- Tracking events: [Events and properties. Examples: counter_incremented{source}, counter_undo{reason}.]

## Testing
- Purpose: [List concrete tests to implement for this feature and where they live. Example: `GenericCounterTests/CounterTests.swift` for logic, `GenericCounterUITests/CounterFlowTests.swift` for E2E.]
- Unit tests: [Core logic and pure functions. Example: increment logic, limits, undo.]
- UI tests: [End-to-end flows validating acceptance criteria. Example: tap +, see count change, persist after relaunch.]
- Acceptance criteria include edge/negative variants: [Each AC lists its own edge cases; no AC is complete without them. Examples: offline, invalid input, interrupted flow.]
