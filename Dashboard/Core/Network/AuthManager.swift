//
//  AuthManager.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//

import Foundation


actor AuthManager {
    private var accessToken: String?
    private var refreshTask: Task<String, Error>?
    private let session: URLSession
    private let refreshURL: URL
    
    init(refreshURL: URL, session: URLSession = .shared) {
        self.refreshURL = refreshURL
        self.session = session
    }
    
    // Retorna o token atual ou renova se estiver vazio
    func validToken() async throws -> String {
        if let accessToken {
            return accessToken
        }
        return try await refreshToken()
    }
    
    // Força a renovação quando a API retorna 401
    func refreshToken() async throws -> String {
        // Se já houver um refresh acontecendo, apenas aguarda o resultado dele
        if let existingTask = refreshTask {
            return try await existingTask.value
        }
        
        let task = Task { () throws -> String in
            defer { refreshTask = nil }
            
            // Simula a chamada de rede para renovar o token
            var request = URLRequest(url: refreshURL)
            request.httpMethod = "POST"
            
            let (data, _) = try await session.data(for: request)
            let newToken = String(decoding: data, as: UTF8.self) // Ex: decodificar JSON real aqui
            
            self.accessToken = newToken
            return newToken
        }
        
        refreshTask = task
        return try await task.value
    }
}
