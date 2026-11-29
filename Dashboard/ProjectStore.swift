//
//  para.swift
//  Dashboard
//
//  Created by Saulo Gatti on 29/11/26.
//

import Foundation
import Combine



@Observable class ProjectStore {
    

    var listProjects : [ProjectModel]
    
    init(listProjects: [ProjectModel]) {
        self.listProjects = listProjects
    }
}
