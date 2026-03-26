//
//  CounterEnvironment.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import SwiftUI

private struct CounterStoreKey: EnvironmentKey {
    static let defaultValue: any CounterStore = SwiftDataCounterStore.live
}

extension EnvironmentValues {
    var counterStore: any CounterStore {
        get { self[CounterStoreKey.self] }
        set { self[CounterStoreKey.self] = newValue }
    }
}
