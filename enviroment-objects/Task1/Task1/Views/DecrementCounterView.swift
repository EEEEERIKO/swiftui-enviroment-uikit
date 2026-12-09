//
//  DecrementCounterView.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 9/12/26.
//


import SwiftUI

struct DecrementCounterView: View {
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        Button {
            counter.decrement()
        } label: {
            Label("Decrement", systemImage: "minus")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
        }
        .buttonStyle(.bordered)
    }
}
