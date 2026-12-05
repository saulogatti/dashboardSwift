//
//  TaskRepositoryProtocol.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//


protocol TaskRepositoryProtocol: Sendable {
    func fetchTasks() async throws -> [TaskItem]
    func syncFromAPI() async throws
}