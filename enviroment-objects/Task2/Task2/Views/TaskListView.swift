//
//  TaskListView.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct TaskListView: View {
    @EnvironmentObject var taskManager: TaskManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Task")
                .font(.headline)
            
            if taskManager.tasks.isEmpty {
                ContentUnavailableView(
                    "No Task Yet",
                    systemImage: "checklist",
                    description: Text("Add a task to get started.")
                )
                .frame(maxWidth: .infinity)
            } else {
                ForEach(
                    Array(taskManager.tasks.enumerated()),
                    id: \.offset
                    
                ) { index, task in
                    HStack {
                        Text(task)
                        
                        Spacer()
                        Text("#\(index)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
