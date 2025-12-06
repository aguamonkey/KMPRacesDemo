//
//   No-op for this simple case.swift
//  iosApp
//
//  Created by Joshua Browne on 06/12/2025.
//

import Foundation
import SwiftUI
import UIKit

struct RacesUIKitContainer: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let vm = RacesViewModel()
        let vc = RacesViewController(viewModel: vm)
        let nav = UINavigationController(rootViewController: vc)
        return nav
    }

    func updateUIViewController(_ uiViewController: UINavigationController,
                                context: Context) {
        // No-op for this simple case
    }
}
