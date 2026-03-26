# Feature Requirements

## Feature Summary
- Name: Counters Core
- Problem statement: Users need a single, fast screen to view and update multiple counters without navigating away.
- Constraints: Single-screen experience; add flow must be minimal (sheet with name and increment); counters work offline; data persists locally.
- Assumptions: Users understand +/− controls; users are fine with a simple list and one counter per row; draft views can proceed without screenshots.

## Functional Requirements
- FR-1: User can view a scrollable list of custom counters, one counter per row.
- FR-2: Each row shows the counter name and current value.
- FR-3: User can increment or decrement a counter value via + and − buttons on the row; counter values cannot go below 0.
- FR-4: User can add a counter from the overview screen via an Add button.
- FR-5: Add Counter sheet includes fields for name (string), increment (positive int), and starting value (int, default 0), plus a Save action.
- FR-6: Newly saved counters appear immediately in the list with value initialized to the starting value.
- FR-7: Counters and values persist across app launches.

## Non-Functional Requirements
- Performance: List renders quickly for typical use (< 200ms for up to 100 counters); increment/decrement feedback is immediate.
- Accessibility: VoiceOver labels for counter name, value, and +/− actions; supports Dynamic Type.
- Localization: English only for now; numeric formatting respects device locale.
- Privacy & security: No accounts; data stored locally only; no network calls.
- Reliability: No data loss when app is terminated or backgrounded.
- Other: Draft views will proceed without screenshots.

## UI/UX Requirements
- Entry points: App launch lands on the counters overview screen.
- Key screens: Counters overview, Add Counter sheet.
- Navigation: No navigation stack; modal sheet for Add Counter only.
- States (empty/loading/error): Empty state explains no counters yet and offers Add button; no loading or error states expected for local-only data.

## Dependencies
- Internal: Shared design system (colors/typography/components) if present.
- External: None.

## Acceptance Criteria
- AC-1: When the app opens with no counters, an empty state is shown with an Add button.
- AC-1-edge-1: If the user dismisses the Add sheet without saving, the list remains empty.
- AC-1-edge-2: Empty state remains visible after canceling the Add sheet.
- AC-2: When the user taps Add, a sheet appears with name, increment, and starting value fields plus Save.
- AC-2-edge-1: Save is disabled if name is empty or only whitespace.
- AC-2-edge-2: Increment defaults to 1 if the user leaves it blank.
- AC-2-edge-3: Starting value defaults to 0 if the user leaves it blank.
- AC-3: Saving a counter adds it to the list with the starting value and the configured increment.
- AC-3-edge-1: Counter name is trimmed of leading/trailing whitespace.
- AC-3-edge-2: Increment must be a positive integer; invalid input shows inline validation and prevents Save.
- AC-3-edge-3: Starting value can be any integer and is stored as entered.
- AC-4: Tapping + increases the counter by its increment; tapping − decreases it by its increment.
- AC-4-edge-1: Counter values cannot go below 0; decrement stops at 0.
- AC-4-edge-2: Rapid taps update smoothly with no missed increments.
- AC-5: Counters and values persist across app relaunch.
- AC-5-edge-1: Data is restored even after force quit.
- AC-5-edge-2: If local storage is empty or corrupted, app falls back to empty state without crashing.
