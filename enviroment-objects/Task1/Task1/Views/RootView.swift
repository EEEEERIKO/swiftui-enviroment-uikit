//
//  RootView.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct RootView: View {
    @StateObject private var counter = Counter()
    
    var body: some View {
        VStack(spacing:24) {
            CounterDisplayView()
            
            HStack(spacing: 12) {
                IncrementCounterView()
                DecrementCounterView()

            }
        }
        .padding(24)
        .environmentObject(counter)
        .navigationTitle("Shared Counter")
    }
}


#Preview {
    NavigationStack {
        RootView()
    }
}
