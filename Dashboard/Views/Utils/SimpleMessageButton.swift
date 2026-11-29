//
//  SimpleMessageButton.swift
//  Dashboard
//
//  Created by Saulo Gatti on 29/11/26.
//


import SwiftUI

struct SimpleMessageButton: View {
    let message: String

    @State private var showingMessage = false

    var body: some View {
        Button("Mostrar aviso") {
            showingMessage = true
        }
        .alert("Aviso", isPresented: $showingMessage) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(message)
        }
    }
}
#Preview {
    SimpleMessageButton(message: "Teste do Aviso")
}

