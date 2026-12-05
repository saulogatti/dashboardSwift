//
//  ProjectModel.swift
//  MyApp
//
//  Created by Saulo Gatti on 29/11/26.
//

import Foundation

/// Modelo de projeto
class ProjectModel : Identifiable {
    let id: Int
    let name: String
    let description: String
    init(name: String, description: String, id: Int) {
        self.name = name
        self.description = description
        self.id = id
    }
}
