//
//  TaskEntity.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//


import SwiftData
import Foundation

@Model
final class TaskEntity {
    @Attribute(.unique) var id: UUID
    var title: String
    var isCompleted: Bool
    
    init(id: UUID, title: String, isCompleted: Bool) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }
    
    func toDomain() -> TaskItem {
        TaskItem(id: id, title: title, isCompleted: isCompleted)
    }
}