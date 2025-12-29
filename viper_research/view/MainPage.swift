//
//  MainPage.swift
//  viper_research
//
//  Created by Rizki Ramadhan Wira Saputra on 02/12/25.
//

import SwiftUI

struct MainPage: View {
    @ObservedObject var presenter: TaskPresenter
    
    @State private var showAddTaskSheet = false
    @State private var selectedTask: TaskItem?
    
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        Picker("Priority Filter", selection: $presenter.filterPriority) {
                            Text("All").tag(Optional<TaskPriority>.none)
                            ForEach(TaskPriority.allCases) { priority in
                                Text(priority.rawValue).tag(Optional(priority))
                            }
                        }
                        .pickerStyle(.menu)
                        .padding(.horizontal)
                        
                        Toggle("Sort by Date", isOn: $presenter.filterByDate)
                            .toggleStyle(.button)
                    }
                    .padding(.vertical, 5)
                }

                List {
                    ForEach(presenter.displayedTasks) { task in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(task.title)
                                    .font(.headline)
                                Text(task.description)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            
                            VStack(alignment: .trailing) {
                                Text(task.priority.rawValue)
                                    .font(.caption2)
                                    .padding(5)
                                    .background(presenter.colorForPriority(task.priority))
                                    .cornerRadius(5)
                                    .foregroundColor(.white)
                                
                                Text(task.dueDate, style: .date)
                                    .font(.caption2)
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedTask = task
                        }
                    }
                    .onDelete(perform: presenter.delete)
                }
            }
            .navigationTitle("Daily Tasks")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showAddTaskSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddTaskSheet) {
                TaskAddEdit(presenter: presenter, taskToEdit: nil)
            }
            .sheet(item: $selectedTask) { task in
                TaskAddEdit(presenter: presenter, taskToEdit: task)
            }
            .onAppear {
                presenter.loadData()
            }
        }
        .onAppear {
            let endTime = CFAbsoluteTimeGetCurrent()
                        let launchTime = endTime - appLaunchStartTime
                        print("VIPER Execution Speed: \(String(format: "%.4f", launchTime)) seconds")
        }
    }
}

#Preview {
    MainPage(presenter: TaskPresenter())
}
