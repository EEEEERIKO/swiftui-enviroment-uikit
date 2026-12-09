//
//  CounterDisplayView.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 9/12/26.
//

import SwiftUI

struct CounterDisplayView: View {
    
    @EnvironmentObject var counter: Counter
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Current Counter")
                .font(.headline)
                .foregroundStyle(.secondary)
            
            Text("\(counter.counterValue)")
                .font(.system(size: 72, weight: .bold, design: .rounded))
                .contentTransition(.numericText())
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(
            Color(uiColor: .secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius:20)
        )
    }
}
