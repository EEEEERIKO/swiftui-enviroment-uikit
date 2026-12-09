//
//  IncrementCounterView.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct IncrementCounterView: View {
    
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        Button {
            counter.increment()
        } label: {
            Label("Increment", systemImage: "plus")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
        }
        .buttonStyle(.borderedProminent)
    }
}
