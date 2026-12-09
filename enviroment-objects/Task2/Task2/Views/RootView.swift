//
//  RootView.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct RootView: View {
    @StateObject private var taskManager = TaskManager()

    var body: some View {
        VStack(spacing: 0) {

            // Scrollable area
            ScrollView {
                TaskListView()
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            Divider()

            // Fixed controls area
            VStack(spacing: 20) {
                AddTaskView()

                RemoveTaskView()
            }
            .padding(20)
            .background(.regularMaterial)
        }
        .environmentObject(taskManager)
        .navigationTitle("Task Manager")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RootView()
    }
}
