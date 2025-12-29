//
//  TaskPresenter.swift
//  viper_research
//
//  Created by Rizki Ramadhan Wira Saputra on 02/12/25.
//

import Foundation
import SwiftUI
import Combine

class TaskPresenter: ObservableObject, TaskInteractorOutput {
    var interactor: TaskInteractor?
    var router: TaskRouter?
    
    @Published var displayedTasks: [TaskItem] = []
    
    @Published var filterPriority: TaskPriority? = nil {
        didSet { applyFilters() }
    }
    @Published var filterByDate: Bool = false {
        didSet { applyFilters() }
    }
    
    private var allTasks: [TaskItem] = []

    func didUpdateTasks(_ tasks: [TaskItem]) {
        self.allTasks = tasks
        applyFilters()
    }

    private func applyFilters() {
        var result = allTasks
        
        if let priority = filterPriority {
            result = result.filter { $0.priority == priority }
        }
        
        if filterByDate {
            result.sort { $0.dueDate < $1.dueDate }
        }
        
        self.displayedTasks = result
    }

    func loadData() {
        interactor?.fetchTasks()
    }
    
    func addNewTask(title: String, description: String, priority: TaskPriority, dueDate: Date) {
        let newTask = TaskItem(title: title, description: description, priority: priority, dueDate: dueDate)
        interactor?.addTask(newTask)
    }
    
    func editTask(task: TaskItem) {
        interactor?.updateTask(task)
    }
    
    func delete(at indexSet: IndexSet) {
        let tasksToDelete = indexSet.map { displayedTasks[$0] }
        tasksToDelete.forEach { task in
            interactor?.deleteTask(id: task.id)
        }
    }

    func colorForPriority(_ priority: TaskPriority) -> Color {
        switch priority {
        case .high: return .red
        case .medium: return .orange
        case .low: return .green
        }
    }
}
