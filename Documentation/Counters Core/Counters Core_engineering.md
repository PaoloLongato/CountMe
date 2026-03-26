# Engineering Requirements

## Dependencies
- Internal: Design system components if present (buttons, text styles).
- External: None.

## Data & API
- Data model:
    - Counter{id: UUID, name: String, value: Int, increment: Int, createdAt: Date, updatedAt: Date}
- Persistence:
    - Local-only persistence via SwiftData.
    - Access abstracted behind a `CounterStore` protocol to keep storage swappable, injected via a custom Environment key with a default value that reflects production configuration (not tests).
- External services: None.

## Migration Strategy
- Use versioned SwiftData schemas from the start (SchemaV1).
- Prefer lightweight migration for additive changes with defaults.

## Instrumentation
- Tracking events: None.

## Testing
- Purpose: Validate counter CRUD-lite (add and increment/decrement) and persistence behavior.
- Unit tests:
    - Counter increment/decrement logic with custom increments.
    - Validation logic for name trimming and increment bounds.
- Integration tests:
    - CounterStore read/write round trip using real local storage.
- Acceptance tests:
    - Add counter flow via ViewModel boundary, including validation and persistence restore.
- UI tests:
    - Optional: Add counter and increment/decrement in the UI if/when required by product.
- Acceptance criteria include edge/negative variants: Each AC listed in product requirements has at least one negative or edge case test.
