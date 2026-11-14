//
//  WorkItem.swift
//  appios
//
//  Created by Darwin Robles Lujan on 10/10/26.
//

import Foundation

struct WorkItem: Identifiable, Equatable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    var createdAt: Date
}
