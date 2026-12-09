//
//  Counter.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import Foundation
import Combine

class Counter: ObservableObject {
    
    @Published var counterValue = 0
    
    func increment() {
        counterValue += 1
    }
    
    func decrement() {
        counterValue -= 1
    }
}
