//
//  UIKitViewControllerRepresentable.swift
//  Task2
//
//  Created by Erik Valencia Cardona on 11/12/26.
//

import SwiftUI

struct UIKitViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> CustomViewController {
        CustomViewController()
    }
    
    func updateUIViewController(
        _ uiViewCOntroller: CustomViewController,
        context: Context
    ) {
        // no updates yet
    }
}
