//
//  TaskAddEdit.swift
//  viper_research
//
//  Created by Rizki Ramadhan Wira Saputra on 02/12/25.
//

import SwiftUI

struct TaskAddEdit: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var presenter: TaskPresenter

    @State private var title: String = ""
    @State private var description: String = ""
    @State private var priority: TaskPriority = .medium
    @State private var dueDate: Date = Date()
    
    var taskToEdit: TaskItem?
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Task Details")) {
                    TextField("Title", text: $title)
                    TextField("Description", text: $description)
                }
                
                Section(header: Text("Attributes")) {
                    Picker("Priority", selection: $priority) {
                        ForEach(TaskPriority.allCases) { priority in
                            Text(priority.rawValue).tag(priority)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    
                    DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)
                }
            }
            .navigationTitle(taskToEdit == nil ? "New Task" : "Edit Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveAction()
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
            .onAppear {
                if let task = taskToEdit {
                    title = task.title
                    description = task.description
                    priority = task.priority
                    dueDate = task.dueDate
                }
            }
        }
    }
    
    private func saveAction() {
        if let existing = taskToEdit {
            let updated = TaskItem(
                id: existing.id,
                title: title,
                description: description,
                priority: priority,
                dueDate: dueDate,
                isCompleted: existing.isCompleted
            )
            presenter.editTask(task: updated)
        } else {
            presenter.addNewTask(title: title, description: description, priority: priority, dueDate: dueDate)
        }
    }
}

#Preview {
    TaskAddEdit(presenter: TaskPresenter(), taskToEdit: nil)
}
