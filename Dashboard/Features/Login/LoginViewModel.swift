//
//  LoginViewModel.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//

import Foundation

@Observable
@MainActor
final class LoginViewModel {
    var access: String = ""
    var isLoading: Bool = true

    
    func loadData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
            self.isLoading = false
        }
    }
}
