//
//  CountMeTests.swift
//  CountMeTests
//
//  Created by Paolo Longato on 26/03/2026.
//

import Foundation
import Testing
@testable import CountMe

struct CounterUnitTests {

    @Test("Increment applies positive increment")
    @MainActor
    func incrementAppliesPositiveIncrement() async throws {
        let counter = Counter(name: "Steps", value: 2, increment: 3)
        let store = TestCounterStore(counters: [counter])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.loadIfNeeded()
        viewModel.incrementCounter(counter)

        #expect(counter.value == 5)
    }

    @Test("Decrement stops at zero")
    @MainActor
    func decrementStopsAtZero() async throws {
        let counter = Counter(name: "Water", value: 1, increment: 5)
        let store = TestCounterStore(counters: [counter])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.loadIfNeeded()
        viewModel.decrementCounter(counter)

        #expect(counter.value == 0)
    }

    @Test("Name is trimmed and validated")
    @MainActor
    func nameIsTrimmedAndValidated() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "   "
        viewModel.addIncrement = "1"
        viewModel.addStartingValue = "0"
        viewModel.saveAdd()

        #expect(store.counters.isEmpty)
    }

    @Test("Increment must be positive")
    @MainActor
    func incrementMustBePositive() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "Books"
        viewModel.addIncrement = "-2"
        viewModel.addStartingValue = "0"
        viewModel.validateAddFields()

        #expect(viewModel.addIncrementError != nil)
        #expect(!viewModel.isSaveEnabled)
    }

    @Test("Starting value accepts any integer")
    @MainActor
    func startingValueAcceptsAnyInteger() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "Countdown"
        viewModel.addIncrement = "1"
        viewModel.addStartingValue = "-5"
        viewModel.saveAdd()

        #expect(store.counters.first?.value == -5)
    }
}

struct CounterStoreIntegrationTests {

    @Test("CounterStore persists and restores counters")
    @MainActor
    func counterStorePersistsAndRestoresCounters() async throws {
        let container = try CounterModelContainer.make(isStoredInMemoryOnly: true)
        let store = SwiftDataCounterStore(modelContainer: container)

        _ = try store.addCounter(name: "Read", startingValue: 3, increment: 2)

        let restored = try store.loadCounters()
        #expect(restored.count == 1)
        #expect(restored.first?.name == "Read")
    }
}

struct CounterAcceptanceTests {

    @Test("Empty state shown when no counters")
    @MainActor
    func emptyStateShownWhenNoCounters() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.loadIfNeeded()

        #expect(viewModel.counters.isEmpty)
    }

    @Test("Empty state remains after canceling add")
    @MainActor
    func emptyStateRemainsAfterCancelingAdd() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.presentAddSheet()
        viewModel.cancelAdd()

        #expect(viewModel.counters.isEmpty)
    }

    @Test("Add sheet shows required fields")
    @MainActor
    func addSheetShowsRequiredFields() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.presentAddSheet()

        #expect(viewModel.addName.isEmpty)
        #expect(viewModel.addIncrement.isEmpty)
        #expect(viewModel.addStartingValue.isEmpty)
    }

    @Test("Save disabled for empty or whitespace name")
    @MainActor
    func saveDisabledForEmptyOrWhitespaceName() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "   "
        viewModel.addIncrement = "1"
        viewModel.addStartingValue = "0"

        #expect(!viewModel.isSaveEnabled)
    }

    @Test("Increment defaults to 1 when blank")
    @MainActor
    func incrementDefaultsToOneWhenBlank() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "Habits"
        viewModel.addIncrement = ""
        viewModel.addStartingValue = "0"

        #expect(viewModel.parsedIncrement() == 1)
    }

    @Test("Starting value defaults to 0 when blank")
    @MainActor
    func startingValueDefaultsToZeroWhenBlank() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "Habits"
        viewModel.addIncrement = "1"
        viewModel.addStartingValue = ""

        #expect(viewModel.parsedStartingValue() == 0)
    }

    @Test("Saving adds counter with starting value and increment")
    @MainActor
    func savingAddsCounterWithStartingValueAndIncrement() async throws {
        let store = TestCounterStore(counters: [])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "Pushups"
        viewModel.addIncrement = "5"
        viewModel.addStartingValue = "10"
        viewModel.saveAdd()

        #expect(store.counters.count == 1)
        #expect(store.counters.first?.value == 10)
        #expect(store.counters.first?.increment == 5)
    }

    @Test("Counter value never drops below zero")
    @MainActor
    func counterValueNeverDropsBelowZero() async throws {
        let counter = Counter(name: "Water", value: 2, increment: 5)
        let store = TestCounterStore(counters: [counter])
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.decrementCounter(counter)

        #expect(counter.value == 0)
    }

    @Test("Add counter flow persists and restores")
    @MainActor
    func addCounterFlowPersistsAndRestores() async throws {
        let container = try CounterModelContainer.make(isStoredInMemoryOnly: true)
        let store = SwiftDataCounterStore(modelContainer: container)
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.addName = "Read"
        viewModel.addIncrement = "2"
        viewModel.addStartingValue = "3"
        viewModel.saveAdd()

        let reloadViewModel = CountersViewModel(counterStore: store)
        reloadViewModel.loadIfNeeded()

        #expect(reloadViewModel.counters.count == 1)
        #expect(reloadViewModel.counters.first?.name == "Read")
    }

    @Test("Corrupted storage falls back to empty state")
    @MainActor
    func corruptedStorageFallsBackToEmptyState() async throws {
        let store = FailingCounterStore()
        let viewModel = CountersViewModel(counterStore: store)

        viewModel.loadIfNeeded()

        #expect(viewModel.counters.isEmpty)
    }
}
@MainActor
private final class TestCounterStore: CounterStore {
    var counters: [Counter]

    init(counters: [Counter]) {
        self.counters = counters
    }

    func loadCounters() throws -> [Counter] {
        counters
    }

    func addCounter(name: String, startingValue: Int, increment: Int) throws -> Counter {
        let counter = Counter(name: name, value: startingValue, increment: increment)
        counters.append(counter)
        return counter
    }

    func updateCounter(_ counter: Counter, newValue: Int) throws {
        counter.value = newValue
    }
}

@MainActor
private final class FailingCounterStore: CounterStore {
    func loadCounters() throws -> [Counter] {
        throw NSError(domain: "CounterStore", code: 1)
    }

    func addCounter(name: String, startingValue: Int, increment: Int) throws -> Counter {
        throw NSError(domain: "CounterStore", code: 1)
    }

    func updateCounter(_ counter: Counter, newValue: Int) throws {
        throw NSError(domain: "CounterStore", code: 1)
    }
}

