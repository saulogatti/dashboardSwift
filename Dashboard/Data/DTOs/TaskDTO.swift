//
//  TaskDTO.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//

import Foundation

struct TaskDTO: Decodable {
    let id: UUID
    let title: String
    let isCompleted: Bool
    
}
