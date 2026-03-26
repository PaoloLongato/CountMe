//
//  Counter.swift
//  CountMe
//
//  Created by Paolo Longato on 26/03/2026.
//

import Foundation
import SwiftData

@Model
final class Counter: Identifiable {
    @Attribute(.unique) var id: UUID
    var name: String
    var value: Int
    var increment: Int
    var createdAt: Date
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        value: Int,
        increment: Int,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.value = value
        self.increment = increment
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
