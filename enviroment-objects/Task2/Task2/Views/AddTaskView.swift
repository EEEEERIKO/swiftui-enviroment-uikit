//
//  AddTaskView.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct AddTaskView: View {
    
    @EnvironmentObject var taskManager: TaskManager
    @State private var newTask = ""
    
    var body: some View {
        VStack(spacing: 12) {
            TextField("Enter a new task", text: $newTask)
                .textFieldStyle(.roundedBorder)
            
            Button {
                taskManager.addTask(newTask)
                newTask = ""
            } label : {
                Label("Add Task", systemImage: "plus")
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .disabled(newTask.trimmingCharacters( in: .whitespacesAndNewlines).isEmpty)
        }
    }
}

#Preview {
    AddTaskView()
}
