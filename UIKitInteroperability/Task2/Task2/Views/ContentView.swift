//
//  ContentView.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 11/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Hello from SwiftUI")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            UIKitViewControllerRepresentable()
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding()
        .navigationTitle("UIKit integration")
    }
}

#Preview {
    NavigationStack{
        ContentView()
    }
}
