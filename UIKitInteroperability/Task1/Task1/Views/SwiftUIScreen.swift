//
//  SwiftUIScreen.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 10/12/26.
//

import SwiftUI

struct SwiftUIScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View{
        VStack(spacing: 24) {
            Text("Hello from SwiftUI")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Button {
                dismiss()
            } label: {
                Label("Dismiss", systemImage: "xmark")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(24)
    }
}


#Preview{
    SwiftUIScreen()
}
