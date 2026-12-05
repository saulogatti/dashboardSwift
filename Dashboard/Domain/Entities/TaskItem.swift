//
//  TaskItem.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//

import Foundation


struct TaskItem: Identifiable, Sendable {
    let id: UUID
    let title: String
    let isCompleted: Bool
}
