//
//  CountersViewModel.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import Foundation
import Observation

@Observable
@MainActor
final class CountersViewModel {
    private(set) var counters: [Counter] = []
    var isAddSheetPresented = false
    var addName = ""
    var addIncrement = ""
    var addStartingValue = ""
    var addIncrementError: String?
    var addStartingValueError: String?

    private var hasLoaded = false
    private var counterStore: any CounterStore

    init(counterStore: any CounterStore) {
        self.counterStore = counterStore
    }

    func updateStoreIfNeeded(_ store: any CounterStore) {
        if ObjectIdentifier(counterStore) != ObjectIdentifier(store) {
            counterStore = store
            hasLoaded = false
        }
    }

    func loadIfNeeded() {
        guard !hasLoaded else { return }
        hasLoaded = true
        do {
            counters = try counterStore.loadCounters()
        } catch {
            counters = []
        }
    }

    func presentAddSheet() {
        resetAddForm()
        isAddSheetPresented = true
    }

    func cancelAdd() {
        isAddSheetPresented = false
        resetAddForm()
    }

    func saveAdd() {
        validateAddFields()
        let trimmedName = addName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }
        guard let incrementValue = parsedIncrement() else { return }
        guard let startingValue = parsedStartingValue() else { return }

        do {
            let counter = try counterStore.addCounter(
                name: trimmedName,
                startingValue: startingValue,
                increment: incrementValue
            )
            counters.append(counter)
            isAddSheetPresented = false
            resetAddForm()
        } catch {
            // Fail silently and keep sheet open to avoid data loss.
        }
    }

    func incrementCounter(_ counter: Counter) {
        let newValue = counter.value + counter.increment
        updateCounter(counter, newValue: newValue)
    }

    func decrementCounter(_ counter: Counter) {
        let newValue = max(0, counter.value - counter.increment)
        updateCounter(counter, newValue: newValue)
    }

    var isSaveEnabled: Bool {
        let trimmedName = addName.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmedName.isEmpty && parsedIncrement() != nil && parsedStartingValue() != nil
    }

    func validateAddFields() {
        addIncrementError = incrementValidationError()
        addStartingValueError = startingValueValidationError()
    }

    func parsedIncrement() -> Int? {
        let trimmed = addIncrement.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return 1
        }
        guard let value = Int(trimmed), value > 0 else {
            return nil
        }
        return value
    }

    func parsedStartingValue() -> Int? {
        let trimmed = addStartingValue.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return 0
        }
        return Int(trimmed)
    }

    private func updateCounter(_ counter: Counter, newValue: Int) {
        do {
            try counterStore.updateCounter(counter, newValue: newValue)
        } catch {
            // Ignore errors to keep UI responsive; data will reload on next launch.
        }
    }

    private func incrementValidationError() -> String? {
        let trimmed = addIncrement.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        guard let value = Int(trimmed), value > 0 else {
            return "Increment must be a positive integer."
        }
        return nil
    }

    private func startingValueValidationError() -> String? {
        let trimmed = addStartingValue.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        guard Int(trimmed) != nil else {
            return "Starting value must be an integer."
        }
        return nil
    }

    private func resetAddForm() {
        addName = ""
        addIncrement = ""
        addStartingValue = ""
        addIncrementError = nil
        addStartingValueError = nil
    }
}
