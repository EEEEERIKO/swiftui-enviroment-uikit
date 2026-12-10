//
//  ViewController.swift
//  Task1
//
//  Created by Erik Valencia Cardona on 10/12/26.
//

import UIKit
import SwiftUI

class ViewController: UIViewController {
    
    @IBAction func openSwiftUI(_ sender: UIButton) {
    
        let swiftUIView = SwiftUIScreen()
        
        let hostingController = UIHostingController(
            rootView: swiftUIView
        )
        
        hostingController.modalPresentationStyle = .fullScreen
        
        present(hostingController, animated: true)
    }
    
        
}
