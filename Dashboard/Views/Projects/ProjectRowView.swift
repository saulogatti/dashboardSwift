//
//  ProjectRowView.swift
//  Dashboard
//
//  Created by Saulo Gatti on 29/11/26.
//

import SwiftUI

struct ProjectRowView: View {
    var projectModel: ProjectModel
    var body: some View {
        
        HStack {

            Text(projectModel.id.formatted())
            Text(projectModel.name)
            Text(projectModel.description, )
            
        }
        .padding(16)
        .font(.headline)
    }
}

#Preview {
    ProjectRowView(
        projectModel: ProjectModel(name: "Teste 2", description: "Saulo 2", id: 1)
    )
}
