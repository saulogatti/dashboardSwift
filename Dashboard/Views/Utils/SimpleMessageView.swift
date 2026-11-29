//
//  ExampleView.swift
//  Dashboard
//
//  Created by Saulo Gatti on 29/11/26.
//

import SwiftUI

struct SimpleMessageView: View {
    @State private var showingMessage = false
    let message: String

    var body: some View {
        VStack {
            Button("Salvar") {
                showingMessage = true
            }

            if showingMessage {
                Text(message)
                    .foregroundStyle(.green)
                    .task {
                        try? await Task.sleep(for: .seconds(2))
                        showingMessage = false
                    }
            }
        }
    }
}
struct ExampleView: View {
    @State private var showingConfirmation = false
    
    var body: some View {
        Button("Continuar") {
            showingConfirmation = true
        }
        .alert("Deseja continuar?", isPresented: $showingConfirmation) {
            Button("Sim") {
                    // Execute a ação confirmada.
            }
            
            Button("Não", role: .cancel) {}
        } message: {
            Text("Você poderá alterar essa escolha depois.")
        }
    }
}


