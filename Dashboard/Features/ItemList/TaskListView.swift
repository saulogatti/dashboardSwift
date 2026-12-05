//
//  TaskListView.swift
//  Dashboard
//
//  Created by Saulo Gatti on 05/12/26.
//


import SwiftUI

struct TaskListView: View {
    @State private var viewModel: TaskListViewModel
    
    init(viewModel: TaskListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            List(viewModel.tasks) { task in
                HStack {
                    Text(task.title)
                    Spacer()
                    if task.isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                }
            }
            .navigationTitle("Tarefas")
            .overlay {
                if viewModel.isLoading && viewModel.tasks.isEmpty {
                    ProgressView()
                }
            }
            .task {
                await viewModel.loadData()
            }
        }
    }
}