//
//  RemoveTaskView.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct RemoveTaskView: View {
    @EnvironmentObject var taskManager: TaskManager
    @State private var taskIndex = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Remove Task")
                .font(.headline)
            
            TextField("Enter task index", text: $taskIndex)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)
            
            Button(role: .destructive) {
                guard let index = Int(taskIndex) else { return }
                    
                    taskManager.removeTask(at: index)
                    taskIndex = ""
                    
                    } label: {
                        Label("Remove Task", systemImage: "trash")
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.bordered)
                    .disabled(
                        Int(taskIndex).map {
                            !taskManager.tasks.indices.contains($0)
                } ?? true
            )
        }
    }
}

#Preview {
    RemoveTaskView()
}
