//
//  CounterModelContainer.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import SwiftData

enum CounterModelContainer {
    static let shared: ModelContainer = {
        do {
            return try make(isStoredInMemoryOnly: false)
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    static func make(isStoredInMemoryOnly: Bool) throws -> ModelContainer {
        let schema = Schema([
            Counter.self,
        ])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: isStoredInMemoryOnly)
        return try ModelContainer(for: schema, configurations: [configuration])
    }
}
