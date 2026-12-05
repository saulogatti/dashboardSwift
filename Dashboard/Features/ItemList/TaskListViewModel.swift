//
//  TaskListViewModel.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//


// Features/ItemList/TaskListViewModel.swift
import Observation
import Foundation

@Observable
@MainActor
final class TaskListViewModel {
    private(set) var tasks: [TaskItem] = []
    private(set) var isLoading = false
    var errorMessage: String?
    
    private let repository: TaskRepositoryProtocol
    
    init(repository: TaskRepositoryProtocol) {
        self.repository = repository
    }
    
    func loadData() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            // Carrega cache local primeiro para resposta instantânea
            tasks = try await repository.fetchTasks()
            
            // Atualiza com dados da API e recarrega do banco
            try await repository.syncFromAPI()
            tasks = try await repository.fetchTasks()
        } catch {
            errorMessage = "Falha ao carregar: \(error.localizedDescription)"
        }
    }
}
