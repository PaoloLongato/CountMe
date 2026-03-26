//
//  CounterStore.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import Foundation
import SwiftData

protocol CounterStore: AnyObject {
    @MainActor func loadCounters() throws -> [Counter]
    @MainActor func addCounter(name: String, startingValue: Int, increment: Int) throws -> Counter
    @MainActor func updateCounter(_ counter: Counter, newValue: Int) throws
}

@MainActor
final class SwiftDataCounterStore: CounterStore {
    static let live = SwiftDataCounterStore(modelContainer: CounterModelContainer.shared)

    private let modelContainer: ModelContainer
    private let modelContext: ModelContext

    init(modelContainer: ModelContainer) {
        self.modelContainer = modelContainer
        self.modelContext = ModelContext(modelContainer)
    }

    func loadCounters() throws -> [Counter] {
        let descriptor = FetchDescriptor<Counter>(sortBy: [SortDescriptor(\.createdAt, order: .forward)])
        return try modelContext.fetch(descriptor)
    }

    func addCounter(name: String, startingValue: Int, increment: Int) throws -> Counter {
        let now = Date()
        let counter = Counter(
            name: name,
            value: startingValue,
            increment: increment,
            createdAt: now,
            updatedAt: now
        )
        modelContext.insert(counter)
        try modelContext.save()
        return counter
    }

    func updateCounter(_ counter: Counter, newValue: Int) throws {
        counter.value = newValue
        counter.updatedAt = Date()
        try modelContext.save()
    }
}
