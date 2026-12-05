//
//  LoginView.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//

import SwiftUI

struct LoginView: View {
    @State private var viewModel : LoginViewModel
    init(viewModel: LoginViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    var body: some View {
        VStack {
            Text("Dados de acesso")
            Text(viewModel.access)
        }
        .overlay(content: {
            if (viewModel.isLoading) {
                ProgressView()
            }
        })
        .task {
            viewModel.loadData()
        }
    }
}

#Preview {
    LoginView(viewModel: LoginViewModel())
}
