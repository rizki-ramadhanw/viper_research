//
//  TaskInteractor.swift
//  viper_research
//
//  Created by Rizki Ramadhan Wira Saputra on 02/12/25.
//

import Foundation

protocol TaskInteractorOutput: AnyObject {
    func didUpdateTasks(_ tasks: [TaskItem])
}

class TaskInteractor {
    weak var output: TaskInteractorOutput?
    private var tasks: [TaskItem] = []
    private let userDefaultsKey = "saved_tasks_viper"
    
    init() {
    }
    
    private func save() {
            do {
                let data = try JSONEncoder().encode(tasks)
                UserDefaults.standard.set(data, forKey: userDefaultsKey)
            } catch {
                print("VIPER Save Error: \(error)")
            }
        }
    
    private func load() {
            guard let data = UserDefaults.standard.data(forKey: userDefaultsKey) else {
                return
            }
            
            do {
                self.tasks = try JSONDecoder().decode([TaskItem].self, from: data)
            } catch {
                self.tasks = []
            }
        }
    
    func fetchTasks() {
        load()
        output?.didUpdateTasks(tasks)
    }
    
    func addTask(_ task: TaskItem) {
        tasks.append(task)
        save()
        output?.didUpdateTasks(tasks)
    }
    
    func updateTask(_ task: TaskItem) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
            save()
            output?.didUpdateTasks(tasks)
        }
    }
    
    func deleteTask(id: UUID) {
        tasks.removeAll { $0.id == id }
        save()
        output?.didUpdateTasks(tasks)
    }
}
