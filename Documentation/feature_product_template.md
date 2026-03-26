# Feature Requirements

## Feature Summary
- Name: [Insert the name of the feature. Example: Quick Add Counter]
- Problem statement: [What is the problem the feature is solving? Example: Users cannot add counts quickly without navigating multiple screens.]
- Constraints: [Product constraints. Examples: iOS 17+ only, no account required, core actions work offline, must comply with Apple HIG.]
- Assumptions: [User behavior or context assumptions. Examples: users will understand +/− controls, users want one-tap actions, reminders are acceptable.]

## Functional Requirements
- FR-1: [User-visible behavior. Example: User can increment a counter from the home screen.]
- FR-2: [User-visible behavior. Example: User can undo the last increment within 5 seconds.]
- FR-3: [User-visible behavior. Example: Counter value syncs across devices.]
- ...

## Non-Functional Requirements
- Performance: [Targets. Examples: increment response < 200ms, list loads < 1s.]
- Accessibility: [Standards and needs. Examples: VoiceOver labels, Dynamic Type supported.]
- Localization: [Supported locales and formats. Examples: en-US, es-ES; region-aware dates and numbers.]
- Privacy & security: [Data handling expectations. Examples: no PII collected, encrypt local data.]
- Reliability: [Failure expectations. Examples: no data loss on app restart, safe retries.]
- Other: [Put here what you cannot classify]

## UI/UX Requirements
- Entry points: [How users reach it. Examples: home screen button, widget.]
- Key screens: [List the screens or views. Examples: Counter detail, quick add modal.]
- Navigation: [How users move through it. Examples: tab bar -> detail -> edit.]
- States (empty/loading/error): [Expected behaviors. Examples: empty state with CTA, retry on error.]

## Dependencies
- Internal: [Product-level dependencies. Examples: shared design system components, content/copy guidelines.]
- External: [External constraints or policies. Examples: App Store guidelines, third-party terms of service.]

## Acceptance Criteria
- AC-1: [Testable statement. Example: When user taps +, the count increases by 1 instantly.] 
- AC-1-edge-1: [Negative / edge case of AC1]
- AC-1-edge-2: [Negative / edge case of AC1]
...
- AC-2: [Testable statement. Example: Undo returns to the previous value within 5 seconds.]
- AC-2-edge-1: [Negative / edge cases of AC1]
- AC-2-edge-2: [Negative / edge cases of AC1]
...
...
