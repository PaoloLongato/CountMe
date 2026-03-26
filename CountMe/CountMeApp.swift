//
//  CountMeApp.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import SwiftUI
import SwiftData

@main
struct CountMeApp: App {
    private let sharedModelContainer = CounterModelContainer.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.counterStore, SwiftDataCounterStore(modelContainer: sharedModelContainer))
        }
        .modelContainer(sharedModelContainer)
    }
}
