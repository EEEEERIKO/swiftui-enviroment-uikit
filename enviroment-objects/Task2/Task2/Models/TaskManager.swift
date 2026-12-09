//
//  TaskManager.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import Foundation
import Combine

class TaskManager: ObservableObject {
    @Published var tasks: [String] = []
    
    func addTask(_ task: String) {
        let trimmedTask = task.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedTask.isEmpty else { return }
        
        tasks.append(trimmedTask)
    }
    
    func removeTask(at index: Int) {
        guard tasks.indices.contains(index) else { return }
        
        tasks.remove(at: index)
    }
}
