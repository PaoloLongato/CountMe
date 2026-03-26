# AGENTS

This repo is maintained with Codex inside Xcode. Keep changes focused on the user request. Follow the workflow rules strictly.

## Project purpose
Write a simple-to-use, fast-access generic counter app with minimal navigation.

## Project Map
- App target: `GenericCounter/GenericCounter`
- Tests: `GenericCounter/GenericCounterTests`, `GenericCounter/GenericCounterUITests`
- Documentation: `GenericCounter/Documentation`

## Documentation Rules & Workflows
- Templates live at the documentation root.
- Feature folders are created in the documentation root only when starting a new feature.
- Each feature folder contains two docs: `<feature name>_product.md` and `<feature name>_engineering.md`.
- Feature docs are derived from the root templates: `feature_product_template.md` and `feature_engineering_template.md`.
- Features are listed in `features.md` from the root. Each line carries the feature name and links to both product and engineering files. Organise as a table.
- Screenshots are required when views must be made.
- Screenshots are guidance only. They are not used for testing.
- Screenshots may be partial or draft; not all states need screenshots.
- If the user wants to start from draft views, proceed without screenshots and note that in the product requirements.
- Screenshots, if available, are referenced in product requirements and stored in the feature folder.

## Development Workflow (SDD/TDD)

### Flow
1. Write product documentation and agree with the user.
2. Write the engineering documentation and agree with the user.
3. Write test stubs matching documentation and agree with the user.
4. Write code and tests, then agree the output with the user.
5. Run the relevant test suites. If tests fail, investigate, refactor the code, and run the tests again. Continue until all required tests are green. Acceptance tests blocked by unavailable or incomplete backend test environments may remain failing temporarily, but must be clearly documented and reported.
6. Present the output and suggest next steps, or wait for further instructions.

### Hard rules
- If code refactoring is needed at any point, first assess whether documentation changes are required and iterate on docs with the user before coding.
- The branch must not be left in a divergent state where code and documentation materially disagree.
- Workflow steps cannot be skipped unless authorised by the user.

## Conventions
- Indentation: 4 spaces.
- Prefer `@State private var` for private view state.
- Avoid force unwraps.
- Avoid Combine; prefer async/await.
- Each `View` should have multiple previews covering meaningful states.
- The app will follow a design system shared between views.
- Prefer Observation to `ObservableObject` when observability is needed.
- Prefer custom Environment keys to `EnvironmentObject`.

## Architecture
- MVVM.
- Views are dumb and contain no business logic.
- View models contain business logic.
- Each top-level feature view has one view model instance.
- Ancillary, auxiliary, or generic views can have no view model, but must be orchestrated by a top-level view that owns the business logic.
- Such views should be reusable across the product as much as possible.
- Cross-cutting concerns are encapsulated in single-purpose services.
- Services are defined via protocols.
- App-level services are injected via Environment.
- View models depend on service protocols, not concrete implementations.

## When Editing
- Keep edits minimal and relevant.
- Use Xcode tools to inspect files.
- Run `BuildProject` only when needed.
- For quick validation, prefer `XcodeRefreshCodeIssuesInFile`.

## Tests
- Unit tests use the Testing framework.
- UI tests use XCUIAutomation.
- Acceptance criteria must map to acceptance tests.
- Acceptance tests are pseudo end-to-end tests run at the ViewModel boundary, not through the UI.
- Acceptance tests should use the real application wiring as far as practical.
- Acceptance tests must use real but ephemeral local storage.
- Acceptance tests may target a dedicated backend test environment when backend coverage is required and such an environment is available.
- Acceptance tests that depend on unavailable or incomplete backend test environments may be temporarily allowed to fail until the required backend support is ready.
- Integration tests verify collaboration between ViewModels and their dependencies below the UI layer.
- Integration tests should use real local storage where persistence behavior is part of the integration under test.
- Integration tests should mock network endpoints and other external dependencies unless the test explicitly requires a real test environment.
- Unit tests verify isolated business logic with dependencies mocked or faked as needed.
- UI tests are reserved for flows that must be validated through the actual user interface.
