//
//  APIClient.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//

import Foundation

struct APIClient: Sendable {
    private let baseURL: URL
    private let session: URLSession
    private let authManager: AuthManager
    
    init(baseURL: URL, authManager: AuthManager, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.authManager = authManager
        self.session = session
    }
    
    func request<T: Decodable>(endpoint: String, allowRetry: Bool = true) async throws -> T {
        let url = baseURL.appendingPathComponent(endpoint)
        var request = URLRequest(url: url)
        
            // 1. Pede o token ao actor (cruza a fronteira de concorrência com 'await')
        let token = try await authManager.validToken()
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
            // 2. Executa a chamada de rede em paralelo (fora do actor)
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
            // 3. Se o token expirou (401), renova no actor e tenta mais uma vez
        if httpResponse.statusCode == 401 && allowRetry {
            _ = try await authManager.refreshToken()
            return try await self.request(endpoint: endpoint, allowRetry: false)
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
